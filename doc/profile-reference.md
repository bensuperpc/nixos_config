# Options & App Reference

## Options

Main typed `myConfig.*` options, set in `systems/<host>/configuration.nix` (the others are defined in `modules/`):

| Option                                  | Values (default first)         | Description                                                                         |
| --------------------------------------- | ------------------------------ | ----------------------------------------------------------------------------------- |
| `myConfig.system.ageRecipient`          | `null`                         | age public key of the host (required, see [installation](installation.md))          |
| `myConfig.drivers.gpu.intel.enable`     | `false`                        | Intel GPU stack                                                                     |
| `myConfig.drivers.gpu.intel.generation` | `"skylake"`, `"old"`, `"xe"`   | `old`: Haswell and older, `skylake`: Broadwell–Comet Lake, `xe`: Alder Lake+, Arc   |
| `myConfig.drivers.gpu.amd.enable`       | `false`                        | AMD GPU stack (GCN and RDNA), LACT daemon                                           |
| `myConfig.drivers.gpu.software.enable`  | `false`                        | Software rendering, no hardware GPU (e.g. VMs)                                      |
| `myConfig.drivers.bluetooth.enable`     | `false`                        | Bluetooth stack (`bluez`)                                                           |
| `myConfig.system.kernel`                | `"latest"`, `"zen"`, `"lts"`   | `server` role sets `"lts"`                                                          |
| `myConfig.system.tpm.enable`            | `false`                        | TPM 2.0 and `systemd-cryptenroll`                                                   |
| `myConfig.system.secureboot.enable`     | `false`                        | Secure Boot with Lanzaboote, replaces `systemd-boot`                                |
| `myConfig.system.impermanence.enable`   | `false`                        | `/persist` bind mounts, root rolled back to `@root-blank` at each boot              |
| `myConfig.system.snapper.enable`        | `false`                        | Snapper btrfs snapshots                                                             |
| `myConfig.gui.desktop`                  | `"none"`, `"plasma"`, `"lxqt"` | Desktop environment, graphical roles set `"plasma"`                                 |
| `myConfig.gui.headless`                 | `false`                        | `server` role sets it: no fonts, audio or Plymouth, asserts no GUI stack is enabled |

## App Bundles

Each file of `apps/` is a plain list of packages and services. A host gets it through its role (`roles/`) or by importing it; `<theme>-all` imports every `<theme>-*`.
Services use `lib.mkDefault`, so a host can override them (`services.printing.enable = false;`), and `disabledModules = [ ../../apps/<file>.nix ];` drops a whole bundle.
Home Manager programs and services are not in `apps/`: each user imports the files of `users/apps/` it needs (see `users/<name>/home/default.nix`).

Only open source packages by default: `lib/unfree-predicate.nix` is the allow-list of the few unfree ones, new proprietary package fails evaluation and names itself, add that name to the list if you accept it.

| File                                             | Content                                                                                      |
| ------------------------------------------------ | -------------------------------------------------------------------------------------------- |
| `desktop.nix`                                    | Power management (power-profiles-daemon), hardware info tools                                |
| `terminals.nix`                                  | Extra terminals                                                                              |
| `network-tools.nix`                              | Wireshark, nmap, OpenVPN, diagnostics, sshx, weechat                                         |
| `browser.nix`                                    | Chromium policies (Firefox and Chromium themselves are in Home Manager)                      |
| `browser-extra.nix`                              | Tor Browser, LibreWolf, Brave, Servo, CLI browsers                                           |
| `communication.nix`                              | Chat, voice and mail                                                                         |
| `office.nix`                                     | LibreOffice, dictionaries, LanguageTool, CUPS printing and drivers, scanners, Nerd Fonts     |
| `multimedia-all.nix`                             | The four `multimedia-*` bundles                                                              |
| `multimedia-video.nix`                           | Video editing, players, codecs, downloaders, OBS Studio                                      |
| `multimedia-audio.nix`                           | Audio editing, DAW, notation, DJ, routing and effects, conversion, playback control          |
| `multimedia-image.nix`                           | Image editing, DTP, tile maps, photo management, diagrams                                    |
| `multimedia-documents.nix`                       | Calibre, PDF tools, OCR, handwritten notes                                                   |
| `utilities.nix`                                  | Monitoring, compression, ClamAV, offline reader                                              |
| `utilities-cli.nix`                              | ripgrep, fd, jq, openssl and other command line and security tools                           |
| `utilities-science.nix`                          | Plotting, QGIS                                                                               |
| `maker.nix`                                      | Electronics, flashing, 3D printing, Flipper Zero                                             |
| `security.nix`                                   | Password cracking, reverse engineering (Ghidra, ImHex, Cutter), kernel hardening checker     |
| `backup.nix`                                     | Backup tools (restic, rustic, resticprofile)                                                 |
| `files.nix`                                      | Transfer, encryption, file search; LocalSend (opens its port)                                |
| `syncthing.nix`                                  | Syncthing tray, opens ports 22000 and 21027 (the service itself is in Home Manager)          |
| `torrent.nix`                                    | qBittorrent, Transmission (clients only)                                                     |
| `torrent-ports.nix`                              | Opens the peer ports 6881 and 51413 (TCP and UDP)                                            |
| `games-all.nix`                                  | The four `games-*` bundles                                                                   |
| `games-launchers.nix`                            | Steam (opens Remote Play and transfer ports), Heroic, Lutris, GameMode, ntsync               |
| `games-emulators.nix`                            | Standalone console, arcade and computer emulators (no RetroArch)                             |
| `games-minecraft.nix`                            | Prism Launcher and map tools                                                                 |
| `games-native.nix`                               | Free games (Doom ports, strategy), KDE games (Plasma only)                                   |
| `dev-all.nix`                                    | The `dev-*` bundles below (Clang, WebAssembly and embedded toolchains live in the devshells) |
| `dev-base.nix`                                   | GCC and base build tools                                                                     |
| `dev-cpp.nix`                                    | C/C++ build systems, caching, quality, debugging                                             |
| `dev-python.nix`                                 | Python 3.13 interpreter (libraries live in the `python313` devshell)                         |
| `dev-rust.nix` / `dev-go.nix` / `dev-dotnet.nix` | Language toolchains                                                                          |
| `dev-qt.nix`                                     | Qt Creator, KDE development tools (Plasma only)                                              |
| `dev-ide.nix`                                    | Pragtical (VS Code is in Home Manager)                                                       |
| `dev-tools.nix`                                  | Lint and Git tools, Bruno, benchmarks                                                        |
| `dev-databases.nix`                              | SQLite, PostgreSQL, MariaDB, Valkey (packages only)                                          |
| `dev-modeling.nix`                               | Godot, Ogre, Blender, FreeCAD, MeshLab                                                       |
| `dev-graphics.nix`                               | Vulkan and OpenGL diagnostics, Mesa OpenCL                                                   |
| `dev-docs.nix`                                   | Man pages, Doxygen, Zola, NixOS manuals                                                      |
| `dev-nix.nix`                                    | Nix cache, pinning and inspection tools                                                      |
| `docker.nix`                                     | Docker and Compose, ports of the default bridge on 127.0.0.1                                 |
| `virtualization.nix`                             | KVM/libvirt host, MicroVM host, Waydroid, quickemu, aarch64-linux emulation                  |
| `network-servers.nix`                            | Nginx, Caddy, Traefik, HAProxy, sslh packages (services stay off)                            |
| `ai.nix`                                         | Ollama service (127.0.0.1:11434), llama.cpp, vLLM                                            |
