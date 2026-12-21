#!/bin/sh

red='\033[0;31m'
yellow='\033[0;33m'
blue='\033[0;34m'
gray='\033[0;90m'
no_color='\033[0m'

error() {
  printf "${red}ERROR${no_color} %s\n" "$1" >&2
  return 1
}

warn() {
  printf "${yellow}WARN${no_color} %s\n" "$1"
}

info() {
  printf "${blue}INFO${no_color} %s\n" "$1"
}

# set CHEZMOI_DEBUG=1 when running chezmoi, which passes it to scripts and hooks
debug() {
  [ "${CHEZMOI_DEBUG:-}" = 1 ] || return 0
  printf "${gray}DEBUG${no_color} %s\n" "$1"
}
