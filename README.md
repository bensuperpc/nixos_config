# NixOS configuration

[![CI](https://github.com/bensuperpc/nixos_config/actions/workflows/ci.yml/badge.svg)](https://github.com/bensuperpc/nixos_config/actions/workflows/ci.yml)

Personal NixOS flake for my desktops, servers and a few family machines.

> **⚠️ Warning:** under active development, expect changes and occasional breakage.

![my desktop environment](assets/image.webp)

## Highlights

- Home Manager and KDE Plasma 6
- Flake deployed with Colmena on multiple hosts
- Open source only (except firmware and few packages)
- A system role + users/home role, per host and per user respectively
- NixOS VM tests + ISO images generation
- Declarative partitioning (disko), impermanence, sops-nix secrets
- Multiple nixpkgs channels per host with `pkgsSets`
- Devshells for C/C++, WebAssembly, embedded, Qt6, Rust etc...
- `microvm.nix` host support (WIP)

## Repository layout

```text
.
├── .github/workflows   # CI: gitleaks + `nix flake check`, scheduled flake.lock update PRs, manual ISO build
├── apps                # App bundles: plain package and service files, sorted by theme
├── assets              # Images
├── devshells           # Development shells
├── doc                 # Installation, options and app reference, devshells
├── flake               # checks, VM tests, formatter, devshells, hosts, Colmena hive, iso generation
├── lib                 # Shared disko layout (GPT + ESP + LUKS + btrfs), unfree package allow-list
├── modules             # `common/` base config, `desktop/` Plasma session, `home/` Home Manager config etc...
├── pkgs                # Custom packages
├── roles               # Lists of imports. `system/`: one per host, `home/`: one per user
├── systems             # `hosts.nix` inventory, then one folder per host
├── tests               # Sample projects for the devshells
├── users               # One folder per user: system account, personal Home Manager settings
├── .sops.yaml          # sops-nix recipients, one creation rule per host file
└── Makefile
```

## Hosts

`systems/hosts.nix` is the inventory, each host has a `systems/<host>/` folder:

```nix
{
  server-1-m710q.ip = "192.168.1.26"; # optional: port, deployUser, channel, buildOnTarget
}
```

| Host             | Role                 | Status                       |
| ---------------- | -------------------- | ---------------------------- |
| `server-1-m710q` | full                 | installed (enrolled in sops) |
| `celestia`       | full                 | installed (enrolled in sops) |
| `rainbow-dash`   | full                 | installed (enrolled in sops) |
| `fluttershy`     | desktop-minimal      | installed (enrolled in sops) |
| `pi-zero2`       | server, Raspberry Pi | not installed (disabled)     |
| `luna`           | family               | WIP (disabled)               |
| `pinkie-pie`     | desktop              | WIP (disabled)               |

New host: [doc/installation.md](doc/installation.md), including [sops enrollment](doc/installation.md#enroll-the-host-in-sops-nix).

## Composing a host

```mermaid
flowchart LR
  inventory["systems/hosts.nix"] --> flake["flake/hosts.nix"]
  flake --> common["roles/system/common.nix<br/>every host"]
  common --> homecommon["roles/home/common.nix<br/>every user"]
  flake --> host["systems/NAME/configuration.nix"]
  host --> role["roles/system/*.nix"]
  host --> users["users/NAME/"]
  host -- per user --> home["roles/home/*.nix"]
  role --> apps["apps/**/*.nix"]
  homecommon --> homemodules["modules/home/"]
  home --> homemodules
  role -. graphical roles .-> desktop["modules/desktop/"]
  host -. extras .-> apps
  flake --> out["nixosConfigurations<br/>colmenaHive (hosts with an ip)"]
```


| System role       | Content                                                                                                                                                        |
| ----------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `server`          | Headless: Docker, Tailscale, CLI and system tools                                                                                                              |
| `family`          | Plasma: KDE apps, browser, downloaders, multimedia without production tools, system tools, office, education, antivirus, communication, torrent, files, backup |
| `desktop-minimal` | Plasma: browser, LibreOffice, VLC, Haruna, downloaders, Tailscale, CLI and system tools                                                                        |
| `desktop`         | `desktop-minimal` role + KDE apps, terminals, network tools, multimedia, science, extra office tools, education, antivirus                                     |
| `workstation`     | `desktop` role + maker, security audit, development, virtualization, network servers                                                                           |
| `full`            | `workstation` + extra browsers, communication, torrent, files, backup, Syncthing, Docker, games, AI                                                            |

| Home role     | Content                                                      |
| ------------- | ------------------------------------------------------------ |
| `common`      | Every user: zsh, starship, direnv, tmux, CLI tools           |
| `desktop`     | Plasma settings, Firefox, Chromium, mpv, KeePassXC           |
| `dev`         | Git, gh, pandoc, VS Code (only if Plasma is on)          |
| `workstation` | `desktop` role + `dev` role                                  |

Exact lists are in `roles/`, the Home Manager config itself in `modules/home/`, options and bundles in [doc/profile-reference.md](doc/profile-reference.md).
With impermanence, modules and bundles add their directories to `environment.persistence."/persist".directories`, hosts add theirs to the same option.

## Prerequisites

- Nix with flakes (`nix-command` + `flakes`)
- `nix develop` provides `colmena`, `sops`, `ssh-to-age` and the linters ([doc/devshell.md](doc/devshell.md))
- The admin age key for the sops secrets, derived from the SSH key `id_ed25519_bensuperpc_2027` and kept **outside the repository** (set `SSH_TO_AGE_PASSPHRASE` if the SSH key has a passphrase):

```bash
nix shell nixpkgs#ssh-to-age
mkdir -p ~/.config/sops/age
(umask 077; ssh-to-age -private-key -i ~/.ssh/id_ed25519_bensuperpc_2027 >> ~/.config/sops/age/keys.txt)
```

## Commands

```bash
make update        # flake update
make check         # nix flake check -L (= CI)
make fmt           # format Nix files
make gc            # garbage collect, deleting generations older than 7 days
make all-systems   # show all system outputs
make build-all     # build every host with nix-fast-build (skips cached ones)
```

Per host of `nixosConfigurations` (`SERVERS` is read from the flake, override it with `make SERVERS="..."`):

```bash
make <host>.test   # dry-run build
make <host>.build  # build the top-level system
make <host>.vm     # build a VM
make <host>.sbom   # build, then write sbom-<host>.{csv,cdx.json,spdx.json}
make <host>.push   # deploy with Colmena (switch), hosts with an `ip` only
make <host>.boot   # deploy with Colmena (boot, then reboot), hosts with an `ip` only
```

## Deploying

From the admin PC: `make <host>.push`.

From the host itself, in a clone of the repository:

```bash
sudo nixos-rebuild switch --flake .#<host>
nix run --inputs-from . nixpkgs#colmena -- apply-local --sudo   # same with Colmena
```

Without a clone, from the public GitHub mirror (only has what was pushed to it):

```bash
nh os switch                     # NH_FLAKE = github:bensuperpc/nixos_config, host = hostname
nrs                              # alias: nixos-rebuild switch --sudo --flake github:bensuperpc/nixos_config#<host>
nixos-rebuild switch --sudo --flake github:bensuperpc/nixos_config/dev#$(hostname)   # another branch
```

## Documentation

- [doc/installation.md](doc/installation.md): live ISO, new host (nixos-anywhere), sops, Secure Boot, TPM2
- [doc/profile-reference.md](doc/profile-reference.md): `myConfig.*` options and app bundles
- [doc/devshell.md](doc/devshell.md): development shells

## Useful resources

- [NixOS](https://nixos.org/), [NixOS Wiki](https://wiki.nixos.org/), [Packages](https://search.nixos.org/packages), [Options](https://search.nixos.org/options), [MyNixOS](https://mynixos.com/)
- [Awesome Nix](https://github.com/nix-community/awesome-nix), [Nix Gaming](https://github.com/fufexan/nix-gaming/)
- Other configurations: [CageKiosk](https://github.com/stefansebekow/CageKiosk), [Midna](https://git.midna.dev/mjm/nix-config), [Natto1784](https://github.com/natto1784/dotfiles), [Fufexan](https://github.com/fufexan/dotfiles), [Tejing1](https://github.com/tejing1/nixos-config), [Ryan4yin](https://github.com/ryan4yin/nix-config), [Phip1611](https://github.com/phip1611/nixos-configs), [Nixicle](https://gitlab.com/hmajid2301/nixicle.git)
- [Btrfs and LUKS with disko](https://haseebmajid.dev/posts/2024-07-30-how-i-setup-btrfs-and-luks-on-nixos-using-disko/)
