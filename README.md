# NixOS Configuration

[![CI](https://github.com/bensuperpc/nixos_config/actions/workflows/ci.yml/badge.svg)](https://github.com/bensuperpc/nixos_config/actions/workflows/ci.yml)

This repository contains my personal NixOS flake used to manage my desktops, servers, and a few family machines.

> **⚠️ Warning:** This repository is under active development, expect changes and occasional breakage.

## Highlights

- Multi-host setup for personal, family, server, and workstation systems
- Flake-based configuration deployed with Colmena (checked to build exactly `nixosConfigurations`)
- Home Manager and KDE Plasma 6 desktop environment
- Declarative disk partitioning with **disko** and impermanence
- Composition by imports: a host picks a role (`roles/`), app bundles (`apps/`) and users
- Typed `myConfig.*` options for hardware and system settings
- Shared user configuration across hosts via `users/<name>/`
- Deterministic package versions + individual packages pinned to the stable channel via `pkgsSets`
- Per-host nixpkgs channel (`unstable` by default, `stable-2605`)
- Devshells for C/C++ (GCC, Clang), WebAssembly, embedded compilers, Qt6, raylib, Python 3.13 and 2, Rust, Java 21
- Makefile helpers for common maintenance, validation, and deployment tasks
- `microvm.nix` host support (WIP) for running lightweight VMs

![my desktop environment](assets/image.webp)

## Repository Layout

```bash
.
├── .github/workflows    # CI: gitleaks + `nix flake check`, scheduled flake.lock update PRs
├── .sops.yaml           # sops-nix recipients and one creation rule per host file
├── assets               # Images and media
├── devshells            # Development shells
├── flake
│   ├── checks.nix       # Flake checks (= CI)
│   ├── dev.nix          # Formatter, packages and devshells
│   └── hosts.nix        # Package sets, hosts, Colmena hive
├── flake.lock           # Flake lock file
├── flake.nix            # Flake inputs
├── apps                 # App bundles: plain package and service files, `<theme>-all` imports `<theme>-*`
├── lib
│   └── disko-presets.nix   # Shared GPT + ESP + LUKS + btrfs layout
├── Makefile
├── modules             # Imported by every host, configured through `myConfig.*`
│   ├── common      # Boot, network, audio, filesystem, SSH, …
│   ├── drivers     # GPU (Intel/AMD/software), Bluetooth
│   ├── gui         # Desktop environment, fonts, Flatpak, desktop services
│   └── microvm     # Lightweight VMs (QEMU, Docker, OCI containers)
├── pkgs                # Custom packages (flake `packages` output)
├── roles               # Lists of app bundles for a kind of PC
├── systems             # `hosts.nix` inventory, then one folder per host: configuration, hardware, disko, sops
├── tests               # Sample projects for the devshells (invariants live in modules as assertions)
└── users               # Per-user system and Home Manager configuration
```

## Host Inventory

`systems/hosts.nix` lists the hosts; each one has a `systems/<host>/` folder.

```nix
{
  server-1-m710q.ip = "192.168.1.26"; # optional: port, deployUser, channel
}
```

- A commented-out entry keeps the folder in the repository but out of the flake outputs.
- Hosts without an IP address are excluded from remote deployment targets.
- Every listed host needs `myConfig.system.ageRecipient` in its `configuration.nix` ([sops-nix enrollment](doc/installation.md#enroll-the-host-in-sops-nix)), or it fails evaluation.

| Host             | Role    | Status                            |
| ---------------- | ------- | --------------------------------- |
| `server-1-m710q` | full    | installed (enrolled in sops)      |
| `rainbow-dash`   | full    | not installed (disabled)          |
| `fluttershy`     | server  | not installed (disabled)          |
| `celestia`       | family  | WIP (disabled)                    |
| `luna`           | family  | WIP (disabled)                    |
| `pinkie-pie`     | desktop | WIP (disabled)                    |

## Prerequisites

- Linux machine with Nix installed
- Flakes enabled (`nix-command` + `flakes`)
- Optional dependency for remote deployment: `colmena` (provided by `nix develop`, with `sops`, `ssh-to-age` and the linters)
- LiveUSB with NixOS installer for new machine installations
- An admin age key to manage the sops secrets

If you don't have an admin age key yet, generate one **outside the repository**, in the default sops location:

```bash
nix shell nixpkgs#age
mkdir -p ~/.config/sops/age
age-keygen -o ~/.config/sops/age/keys.txt
```

## Quick Start

### Validate the flake

```bash
nix flake show
nix flake check -L
```

Evaluate a host build locally (dry-run):

```bash
nix build --extra-experimental-features "nix-command flakes" .#nixosConfigurations.server-1-m710q.config.system.build.toplevel --dry-run --show-trace --verbose
```

## Deployment

### Apply a host configuration locally

```bash
sudo nixos-rebuild switch --flake .#server-1-m710q
```

### Colmena

```bash
colmena apply --on server-1-m710q --show-trace --verbose
```

To deploy a host from itself instead (no SSH), from a temporary clone of the repository on it:

```bash
nix run --inputs-from . nixpkgs#colmena -- apply-local --sudo
```

## Installation

Go to [installation.md](doc/installation.md) for instructions on installing a new host.

## Rebuilding a host

To rebuild a host from itself, use the GitHub mirror (public, no auth), which only has what was pushed to it:

```bash
nh os switch                     # NH_FLAKE = github:bensuperpc/nixos_config, host = hostname
nrs                              # alias: nixos-rebuild switch --sudo --flake github:bensuperpc/nixos_config#<host>
nixos-rebuild switch --sudo --flake github:bensuperpc/nixos_config/dev#$(hostname)   # another branch
```

## Make Targets

Common targets (they run the host's `nix`):

```bash
make update        # flake update
make check         # flake check
make fmt           # format Nix files
make gc            # garbage collect the store, deleting generations older than 7 days
make all-systems   # show all system outputs
make build-all     # build every host's top-level with nix-fast-build (skips cached ones)
```

Per-host targets, for every host of `nixosConfigurations` (`SERVERS` is read from the flake, override it with `make SERVERS="..."`):

```bash
make <host>.test   # dry-run build
make <host>.build  # build top-level system closure
make <host>.vm     # build VM
make <host>.sbom   # build, then write an SBOM (sbom-<host>.{csv,cdx.json,spdx.json}) with sbomnix
make <host>.push   # deploy with Colmena (switch), hosts with an `ip` only
make <host>.boot   # deploy with Colmena (boot, then reboot), hosts with an `ip` only
```

## Host Roles

A host imports one role from `roles/`, plus any extra app bundle and its users:

```nix
imports = [
  ./hardware-configuration.nix
  ./disko.nix
  ../../roles/family.nix
  ../../apps/games-minecraft.nix
  ../../users/bensuperpc/system.nix
];
```

Exceptions on a host:

```nix
services.printing.enable = false;                 # one service set by a bundle
disabledModules = [ ../../apps/torrent.nix ];     # a whole bundle (a mistyped path is silently ignored)
```

Bundles named `<theme>-all` only import the `<theme>-*` ones.

| Role          | GUI / kernel      | App bundles |
| ------------- | ----------------- | ----------- |
| `server`      | headless, `lts`   | `docker` |
| `family`      | Plasma, `latest`  | `desktop`, `browser`, `multimedia-all`, `utilities`, `office`, `communication`, `torrent`, `files` |
| `desktop`     | Plasma, `latest`  | `desktop`, `terminals`, `network-tools`, `browser`, `multimedia-all`, `utilities`, `utilities-cli`, `utilities-science`, `office` |
| `workstation` | Plasma, `latest`  | `desktop` role + `utilities-advanced`, `dev-all`, `virtualization`, `network-servers` |
| `full`        | Plasma, `latest`  | `workstation` role + `browser-extra`, `communication`, `torrent`, `torrent-ports`, `files`, `syncthing`, `docker`, `games-all`, `ai` |

With impermanence, modules and app bundles add the directories they need to
`environment.persistence."/persist".directories`; add host-specific ones to the same option.

## App Reference

Go to [profile-reference.md](doc/profile-reference.md)

## Development Shells

Go to [devshell.md](doc/devshell.md)

## Useful Resources

### Nix & NixOS

- [NixOS](https://nixos.org/)
- [NixOS Wiki](https://wiki.nixos.org/)
- [NixOS Search (Packages)](https://search.nixos.org/packages)
- [NixOS Search (Options)](https://search.nixos.org/options)
- [MyNixOS](https://mynixos.com/)
- [Awesome Nix](https://github.com/nix-community/awesome-nix)
- [Nix Gaming](https://github.com/fufexan/nix-gaming/)

### Other NixOS Configurations

- [CageKiosk](https://github.com/stefansebekow/CageKiosk)
- [Midna](https://git.midna.dev/mjm/nix-config)
- [Natto1784](https://github.com/natto1784/dotfiles)
- [Fufexan](https://github.com/fufexan/dotfiles)
- [Tejing1](https://github.com/tejing1/nixos-config)
- [Ryan4yin](https://github.com/ryan4yin/nix-config)
- [Phip1611](https://github.com/phip1611/nixos-configs)
- [Nixicle](https://gitlab.com/hmajid2301/nixicle.git)
- [Haseeb Majid](https://haseebmajid.dev/posts/2024-07-30-how-i-setup-btrfs-and-luks-on-nixos-using-disko/)
