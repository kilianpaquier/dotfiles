# same rules as mise: install selected, uninstall deselected, leave unknown packages alone

{{- $git_editor := "VIM" }}
{{- $office_config := joinPath .chezmoi.homeDir ".config/office/configuration.xml" }}
{{- $wanted := list "7zip.7zip" "Spotify.Spotify" }}
{{- $pinned := list }}

{{- if has "vscode" .ide }}
  {{- $git_editor = "VisualStudioCode" }}
  {{- $wanted = append $wanted "Microsoft.VisualStudioCode" }}
{{- end }}
{{- /* Git comes after VS Code, since its EditorOption only resolves VS Code when it's already installed. */}}
{{- $wanted = append $wanted "Git.Git" }}
{{- if has "intellij" .ide }}{{- $wanted = append $wanted "JetBrains.IntelliJIDEA.Ultimate" }}{{- end }}
{{- if has "zed" .ide }}{{- $wanted = append $wanted "ZedIndustries.Zed" }}{{- end }}

{{- if eq .profile "home" }}
  {{- $wanted = concat $wanted (list "Brave.Brave" "Discord.Discord" "Netbird.Netbird" "FilenCloud.FilenSync" "Nextcloud.NextcloudDesktop" "TheDocumentFoundation.LibreOffice") }}
  {{- $wanted = concat $wanted (list "Microsoft.DotNet.DesktopRuntime.10" "Microsoft.DotNet.DesktopRuntime.8" "IDRIX.VeraCrypt") }}
  {{- $wanted = concat $wanted (list "Yubico.Authenticator" "Yubico.YubiKeyManagerCLI" "Yubico.YubiKeySmartCardMinidriver") }}
  {{- if .gaming }}
    {{- $wanted = concat $wanted (list "CPUID.CPU-Z" "OCBase.OCCT.Personal" "REALiX.HWiNFO" "Guru3D.Afterburner" "Guru3D.RTSS" "Ubisoft.Connect" "Valve.Steam") }}
  {{- end }}
{{- end }}
{{- if eq .profile "soprasteria" }}{{- $wanted = concat $wanted (list "Mozilla.Firefox" "Obsidian.Obsidian") }}{{- end }}

{{- if .office.apps }}
  {{- $wanted = append $wanted "Microsoft.Office" }}
  {{- $pinned = append $pinned "Microsoft.Office" }}
  {{- if has "OneDrive" .office.apps }}{{- $wanted = append $wanted "Microsoft.OneDrive" }}{{- end }}
  {{- if has "Teams" .office.apps }}{{- $wanted = append $wanted "Microsoft.Teams" }}{{- end }}
{{- end }}

$wanted = @(
{{- range $wanted }}
  '{{ . }}'
{{- end }}
)

# every package a condition above can select, the only ones this script may uninstall
$managed = @(
  'Git.Git', 'Spotify.Spotify', '7zip.7zip'
  'Microsoft.VisualStudioCode', 'JetBrains.IntelliJIDEA.Ultimate', 'ZedIndustries.Zed'
  'Brave.Brave', 'Discord.Discord', 'Netbird.Netbird', 'FilenCloud.FilenSync', 'Nextcloud.NextcloudDesktop', 'TheDocumentFoundation.LibreOffice'
  'Microsoft.DotNet.DesktopRuntime.10', 'Microsoft.DotNet.DesktopRuntime.8'
  'IDRIX.VeraCrypt',
  'Yubico.Authenticator', 'Yubico.YubiKeyManagerCLI', 'Yubico.YubiKeySmartCardMinidriver'
  'CPUID.CPU-Z', 'OCBase.OCCT.Personal', 'REALiX.HWiNFO', 'Guru3D.Afterburner', 'Guru3D.RTSS'
  'Ubisoft.Connect', 'Valve.Steam'
  'Microsoft.Office', 'Microsoft.OneDrive', 'Microsoft.Teams', 'Mozilla.Firefox', 'Obsidian.Obsidian'
)

# packages that update themselves, whose winget upgrade would reinstall them with the manifest's default arguments
$pinned = @(
{{- range $pinned }}
  '{{ . }}'
{{- end }}
)

# install arguments per package, a package without an entry installs interactively
$arguments = @{
  # wizard choices differing from the installer defaults, /COMPONENTS drops every unlisted component
  'Git.Git' = @('-h', '--custom', (@(
    '/COMPONENTS=windowsterminal'
    '/o:CRLFOption=CRLFCommitAsIs'
    '/o:CURLOption=WinSSL'
    '/o:DefaultBranchOption=main'
    '/o:EditorOption={{ $git_editor }}'
    '/o:GitPullBehaviorOption=FFOnly'
    '/o:SSHOption=ExternalOpenSSH'
  ) -join ' '))
{{- if .office.apps }}
  # replaces the manifest's configuration, which installs the full suite, with its quotes escaped since Windows PowerShell passes them to winget as is
  'Microsoft.Office' = @('--override', '/configure \"{{ $office_config }}\"')
{{- end }}
}

# configuration file per package, installed again with --force once its hash differs from the one recorded at its last install
$configurations = @{
{{- if .office.apps }}
  'Microsoft.Office' = '{{ $office_config }}' # {{ includeTemplate "private_dot_config/office/configuration.xml.tmpl" . | sha256sum }}
{{- end }}
}

$export = Join-Path $env:TEMP 'winget-export.json'
winget export -o $export --accept-source-agreements --nowarn | Out-Null
$installed = @((Get-Content -Raw $export | ConvertFrom-Json).Sources.Packages.PackageIdentifier)

$state = Join-Path $env:LOCALAPPDATA 'chezmoi\winget'
$reconfigure = @($configurations.Keys | Where-Object { $_ -in $installed -and (Get-FileHash $configurations[$_]).Hash -ne (Get-Content (Join-Path $state $_) -ErrorAction SilentlyContinue) })

foreach ($id in $wanted | Where-Object { $_ -notin $installed -or $_ -in $reconfigure }) {
  Write-Host "installing $id"

  $extra = $arguments[$id]
  if (-not $extra) { $extra = @('-i') }
  if ($id -in $reconfigure) { $extra += '--force' }

  winget install -e --id $id @extra
  if ($LASTEXITCODE -eq 0 -and $configurations[$id]) {
    New-Item -ItemType Directory -Path $state -Force | Out-Null
    Set-Content -Path (Join-Path $state $id) -Value (Get-FileHash $configurations[$id]).Hash
  }
}

foreach ($id in $pinned) { winget pin add -e --id $id --nowarn | Out-Null }

foreach ($id in $managed | Where-Object { $_ -notin $wanted -and $_ -in $installed }) {
  Write-Host "uninstalling $id"
  winget pin remove -e --id $id | Out-Null
  winget uninstall -e -i --all-versions --id $id
  Remove-Item -Path (Join-Path $state $id) -ErrorAction SilentlyContinue
}

Write-Verbose "upgrading the winget packages"
winget upgrade --all
