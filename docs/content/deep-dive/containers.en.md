---
description: Rootless container runtimes.
title: Containers
weight: 40
---

**Docker**, [**Podman**](https://podman.io) or both can be used as container runtimes (rootless mode only), the former being widely used
while the latter offers more flexibility, since it doesn't need a *daemon* running in the background
and can therefore reuse the current terminal's environment variables, such as a proxy.

When you pick both, the engine you choose during the install builds the [sandbox image](/deep-dive/agents#kernel-isolated-level) and runs **gitlab-ci-local**.

> [!warning]
> Deselecting a runtime deletes its storage, with every image, container and volume in it.

## Rootless mode

Both runtimes run containers as your user instead of root, in a user namespace where root inside a container is you
and the other container users take IDs from your subordinate range.

A container that broke out would only have your rights,
although none can bind a port below `1024` unless root lowers `/proc/sys/net/ipv4/ip_unprivileged_port_start`.

The apply asks for `sudo` once to set up:

- The `uidmap` tools.
- The subordinate ID range `100000-165535`, when the system has none yet.
- Linger, which starts **Docker** at boot and keeps it running after logout.

Add `/etc/subuid` or `/etc/subgid` to `~/.config/chezmoi/chezmoiignore` to manage the ranges yourself.
