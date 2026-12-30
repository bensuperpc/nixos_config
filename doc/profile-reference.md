# Options & app reference

## Options

Main typed `myConfig.*` options, set in `systems/<host>/configuration.nix` (the others are defined in `modules/`):

| Option                                  | Values (default first)         | Description                                                                         |
| --------------------------------------- | ------------------------------ | ----------------------------------------------------------------------------------- |
| `myConfig.system.ageRecipient`          | `null`                         | age public key of the host (required, see [installation](installation.md))          |
| `myConfig.system.deploy.authorizedKeys` | `[ ]`                          | SSH keys of the `deploy` account used by Colmena    |
| `myConfig.drivers.gpu.intel.enable`     | `false`                        | Intel GPU stack                                                                     |
| `myConfig.drivers.gpu.intel.generation` | `"skylake"`, `"old"`, `"xe"`   | `old`: Haswell and older, `skylake`: Broadwell–Comet Lake, `xe`: Alder Lake+, Arc   |
| `myConfig.drivers.gpu.amd.enable`       | `false`                        | AMD GPU stack (GCN and RDNA), LACT daemon                                           |
| `myConfig.drivers.bluetooth.enable`     | `false`                        | Bluetooth stack (`bluez`)                                                           |
| `myConfig.system.tpm.enable`            | `false`                        | TPM 2.0 and `systemd-cryptenroll`                                                   |
| `myConfig.system.secureboot.enable`     | `false`                        | Secure Boot with Lanzaboote, replaces `systemd-boot`                                |
| `myConfig.system.impermanence.enable`   | `false`                        | `/persist` bind mounts, root rolled back to `@root-blank` at each boot              |
| `myConfig.system.snapper.enable`        | `false`                        | Snapper btrfs snapshots                                                             |

There is no option for the desktop: the graphical system roles import `modules/desktop/` (Plasma 6, audio, fonts, Flatpak, GPG agent, AppImage, printing and scanning).

## App bundles

Each file of `apps/` is a plain list of packages and services.
A host gets it through its role (`roles/`) or by importing it.
Importing the `dev`, `games` or `multimedia` folder gets every file of that folder.
Services use `lib.mkDefault`, so a host can override them (`services.printing.enable = false;`), and `disabledModules = [ ../../apps/<folder>/<file>.nix ];` drops a whole bundle.
Home Manager programs and services are not in `apps/`: they are in `modules/home/`, grouped by the roles of `roles/home/`, and each host picks one per user with `home-manager.users.<name>.imports`.

Only open source packages by default: `lib/unfree-predicate.nix` is the allow-list of the few unfree ones, a new proprietary package fails evaluation and names itself, add that name to the list if you accept it.

| File                                     | Content                                                                                                                  |
| ---------------------------------------- | ------------------------------------------------------------------------------------------------------------------------ |
| `desktop/kde.nix`                        | KDE apps on top of Plasma's own: system tools, hardware info, accessibility, personal organisers                         |
| `desktop/education.nix`                  | KDE education apps                                                                                                       |
| `desktop/terminals.nix`                  | Extra terminals, Yakuake                                                                                                 |
| `desktop/office.nix`                     | LibreOffice, spelling and hyphenation dictionaries                                                                       |
| `desktop/office-extra.nix`               | LanguageTool, PDF tools, Calibre, Kiwix, draw.io, Typst, Scribus, OCR, handwritten notes                                 |
| `internet/browser.nix`                   | Chromium policies (Firefox and Chromium themselves are in Home Manager)                                                  |
| `internet/browser-extra.nix`             | Tor Browser, LibreWolf, Brave, Konqueror, Servo, CLI browsers                                                            |
| `internet/communication.nix`             | Chat, voice, mail and IRC                                                                                                |
| `internet/downloaders.nix`               | yt-dlp, gallery-dl and two graphical video and media downloaders                                                         |
| `internet/torrent.nix`                   | qBittorrent, Transmission, KTorrent (clients only)                                                                       |
| `internet/torrent-ports.nix`             | Opens the peer ports 6881 and 51413 (TCP and UDP)                                                                        |
| `network/tools.nix`                      | Wireshark, nmap, tcpdump, mtr, iftop, sshfs, OpenVPN, TigerVNC, mosh, diagnostics, sshx                                  |
| `network/tailscale.nix`                  | Tailscale                                                                                                                |
| `network/servers.nix`                    | Nginx, Caddy, Traefik, HAProxy, sslh packages (services stay off)                                                        |
| `network/syncthing.nix`                  | Syncthing user service and tray, opens ports 22000 and 21027                                                             |
| `multimedia/`                            | The seven bundles below                                                                                                  |
| `multimedia/players.nix`                 | VLC, Haruna                                                                                                              |
| `multimedia/video.nix`                   | Other players, webcam, Jellyfin client, video codecs, conversion, optical media                                          |
| `multimedia/video-production.nix`        | Video and subtitle editing, upscaling, OBS Studio                                                                        |
| `multimedia/audio.nix`                   | Music player, audio editing, recording, CD ripping, routing and effects, conversion, playback control                    |
| `multimedia/audio-production.nix`        | DAW, trackers, notation, DJ, synthesizer                                                                                 |
| `multimedia/image.nix`                   | GIMP and KolourPaint, viewing, photo management, image formats                                                           |
| `multimedia/image-production.nix`        | Painting, vector and RAW editing, upscaling, animation, pixel art                                                        |
| `utilities/system.nix`                   | Monitoring, hardware info, disk and filesystem tools, compression, data recovery (no GUI)                                |
| `utilities/cli.nix`                      | ripgrep, fd, jq, openssl and other command line and security tools, uutils coreutils, nix-ld, comma                      |
| `utilities/files.nix`                    | Transfer, encryption, file search and managers; LocalSend (opens its port)                                               |
| `utilities/backup.nix`                   | Backup tools (restic, rustic, resticprofile, KBackup, Kup)                                                               |
| `science.nix`                            | Plotting, QGIS                                                                                                           |
| `games/`                                 | The four bundles below                                                                                                   |
| `games/launchers.nix`                    | Steam (opens Remote Play and transfer ports), Heroic, Lutris, umu-launcher, Moonlight, GameMode, gamescope               |
| `games/emulators.nix`                    | Standalone console, arcade and computer emulators (no RetroArch)                                                         |
| `games/minecraft.nix`                    | Prism Launcher and map tools                                                                                             |
| `games/native.nix`                       | Free games (Doom ports, strategy), KDE games (Plasma only)                                                               |
| `dev/`                                   | The bundles below (cross toolchains and project libraries live in the devshells)                                         |
| `dev/cpp.nix`                            | GCC, C/C++ build systems, caching (ccache, sccache), quality, debugging                                                  |
| `dev/python.nix`                         | Python 3.14, uv, Ruff (libraries live in the `python` devshell)                                                          |
| `dev/rust.nix` / `go.nix` / `dotnet.nix` | Language toolchains and language servers                                                                                 |
| `dev/editors.nix`                        | Vim, Neovim, Helix, Pragtical, Qt Creator, KDevelop (VS Code is in Home Manager)                                         |
| `dev/tools.nix`                          | Lint and Git tools, diff, UML and translation tools, Bruno, benchmarks                                                   |
| `dev/databases.nix`                      | SQLite and its browser, PostgreSQL, MariaDB, Valkey (packages only)                                                      |
| `dev/gamedev.nix`                        | Godot, Blender, Tiled                                                                                                    |
| `dev/graphics.nix`                       | Vulkan and OpenGL diagnostics, Mesa OpenCL                                                                               |
| `dev/docs.nix`                           | Man pages, Doxygen, help2man, Graphviz, Mermaid, Zola, NixOS manuals                                                     |
| `dev/nix.nix`                            | Nix cache, pinning, lint and inspection tools                                                                            |
| `dev/devshells.nix`                      | `gcc` and `rust` devshells usable without Internet                                                                       |
| `virtualization/docker.nix`              | Docker and Compose, ports of the default bridge on 127.0.0.1                                                             |
| `virtualization/vm.nix`                  | KVM/libvirt host, MicroVM host, Waydroid, quickemu, aarch64-linux emulation                                              |
| `maker.nix`                              | Electronics, logic analyzer, flashing, CAD, 3D design and printing, Flipper Zero                                         |
| `security/antivirus.nix`                 | ClamAV with a daily scan                                                                                                 |
| `security/audit.nix`                     | Password cracking, reverse engineering (Ghidra, ImHex, Cutter, binwalk), hardening audit                                 |
| `ai.nix`                                 | Ollama service (127.0.0.1:11434), local inference, chat clients, opencode, speech, markitdown, llmfit                    |
