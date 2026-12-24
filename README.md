# NixOS configuration

[![CI](https://github.com/bensuperpc/nixos_config/actions/workflows/ci.yml/badge.svg)](https://github.com/bensuperpc/nixos_config/actions/workflows/ci.yml)

Personal NixOS flake for my desktops, servers and a few family machines.

> **⚠️ Warning:** under active development, expect changes and occasional breakage.

![my desktop environment](assets/image.webp)

## Highlights

- Flake deployed with Colmena (checked to build exactly `nixosConfigurations`)
- Open source only, unfree packages need an explicit entry in `lib/unfree-predicate.nix`
- NixOS VM tests in `flake/vm-ssh.nix` and `flake/vm-dns.nix`, run by `nix flake check` (need KVM)
- A host is a system role (`roles/system/`) + users (`users/`), and picks one home role (`roles/home/`) per user
- Typed `myConfig.*` options for hardware and system settings
- Home Manager and KDE Plasma 6
- Declarative partitioning (disko), impermanence, sops-nix secrets
- One nixpkgs channel per host (`unstable` by default, or `stable-2611`), single packages pinned to a channel (including 26.05) with `pkgsSets`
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
├── flake               # checks.nix (= CI), vm-*.nix (VM tests), dev.nix (formatter, devshells), hosts.nix (hosts, Colmena hive), iso.nix (live ISO)
├── lib                 # Shared disko layout (GPT + ESP + LUKS + btrfs), unfree package allow-list
├── modules             # `common/` base config, `desktop/` Plasma session, `home/` Home Manager config, the rest is enabled with `myConfig.*`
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

- Without `ip`, a host is not a Colmena deployment target.
- `buildOnTarget = false` makes Colmena build on the admin PC instead of the host (too small to build, e.g. the Pi).
- Every listed host needs `myConfig.system.ageRecipient` ([sops enrollment](doc/installation.md#enroll-the-host-in-sops-nix)), or evaluation fails.


| Host             | Role                 | Status                       |
| ---------------- | -------------------- | ---------------------------- |
| `server-1-m710q` | full                 | installed (enrolled in sops) |
| `celestia`       | full                 | installed (enrolled in sops) |
| `rainbow-dash`   | full                 | installed (enrolled in sops) |
| `fluttershy`     | desktop-minimal      | installed (enrolled in sops) |
| `pi-zero2`       | server, Raspberry Pi | not installed (disabled)     |
| `luna`           | family               | WIP (disabled)               |
| `pinkie-pie`     | desktop              | WIP (disabled)               |

New host: [doc/installation.md](doc/installation.md).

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

A host imports one system role, its users and any extra bundle, then picks one home role per user (no role means `common` only):

```nix
imports = [
  ./hardware-configuration.nix
  ./disko.nix
  ../../roles/system/family.nix
  ../../apps/games/minecraft.nix
  ../../users/bensuperpc
  ../../users/daisy
];

home-manager.users.bensuperpc.imports = [ ../../roles/home/desktop.nix ];
```

Exceptions on a host:

```nix
services.printing.enable = false;                          # one service set by a role
disabledModules = [ ../../apps/internet/torrent.nix ];     # a whole bundle (a mistyped path is silently ignored)
```

| System role       | Content                                                                                                        |
| ----------------- | -------------------------------------------------------------------------------------------------------------- |
| `server`          | Headless: Docker, Tailscale, CLI and system tools                                                              |
| `family`          | Plasma: browser, multimedia, system tools, office, education, antivirus, communication, torrent, files, backup |
| `desktop-minimal` | Plasma: browser, LibreOffice, VLC, Haruna, Tailscale, CLI and system tools                                     |
| `desktop`         | `desktop-minimal` role + KDE apps, terminals, network tools, multimedia, science, office, education, antivirus |
| `workstation`     | `desktop` role + maker, security audit, development, virtualization, network servers                           |
| `full`            | `workstation` + extra browsers, communication, torrent, files, backup, Syncthing, Docker, games, AI            |

Graphical roles all include the Plasma session with printing and scanning (`modules/desktop/`), and all but `desktop-minimal` the KDE apps (`apps/desktop/kde.nix`).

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
