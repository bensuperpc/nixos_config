# Options & App Reference

## Hardware, System & GUI Options

Hardware drivers, platform flags, desktop environment, and kernel policy are configured directly with typed `myConfig.*` options in `systems/<host>/configuration.nix`:

| Option | Values / Default | Description |
| --- | --- | --- |
| `myConfig.drivers.gpu.intel.enable` | `false` | Intel GPU driver stack |
| `myConfig.drivers.gpu.intel.generation` | `"old"`, `"skylake"` (default), `"xe"` | Intel iGPU/Arc generation (`old`: Haswell and older, `skylake`: Broadwell–Comet Lake, `xe`: Alder Lake+) |
| `myConfig.drivers.gpu.amd.enable` | `false` | AMD GPU driver stack (GCN and RDNA) |
| `myConfig.drivers.gpu.software.enable` | `false` | Software GPU driver stack, no hardware GPU (e.g. VMs) |
| `myConfig.drivers.bluetooth.enable` | `false` | Bluetooth stack (`bluez`) |
| `myConfig.system.kernel` | `"latest"` (default), `"zen"`, `"lts"` | Kernel variant (`server` role defaults to `"lts"`, graphical roles default to `"latest"`) |
| `myConfig.system.tpm.enable` | `false` | TPM 2.0 support and `systemd-cryptenroll` integration |
| `myConfig.system.secureboot.enable` | `false` | Secure Boot via Lanzaboote; replaces `systemd-boot` |
| `myConfig.system.impermanence.enable` | `false` | `/persist` bind mounts and root rollback to `@root-blank` at each boot |
| `myConfig.system.snapper.enable` | `false` | Snapper btrfs snapshots |
| `myConfig.gui.desktop` | `"none"` (default), `"plasma"`, `"lxqt"` | Desktop environment (graphical roles default to `"plasma"`) |
| `myConfig.gui.headless` | `false` | Headless mode (`server` role default): disables fonts, audio and Plymouth, and asserts no GUI stack is enabled |

## App Bundles

Each file of `apps/` is a plain list of packages and services. A host gets it through its role (`roles/`) or by importing it.
Services are set with `lib.mkDefault` (`services.printing.enable = false;` works on a host); `disabledModules = [ ../../apps/<file>.nix ];` drops a whole bundle.

| File | Content |
| --- | --- |
| `desktop.nix` | Power profiles daemon, hardware info tools |
| `terminals.nix` | Extra terminals |
| `network-tools.nix` | Wireshark, nmap, OpenVPN, diagnostics, sshx, weechat |
| `browser.nix` | Firefox and Chromium |
| `browser-extra.nix` | Tor Browser, LibreWolf, Brave, Servo, CLI browsers |
| `communication.nix` | Chat, voice and mail |
| `office.nix` | Office suite, printing, Nerd Fonts |
| `multimedia-all.nix` | The four `multimedia-*` bundles |
| `multimedia-video.nix` | Video editing, players, codecs, downloaders |
| `multimedia-audio.nix` | Audio editing, conversion, playback control |
| `multimedia-image.nix` | Image editing, photo management, diagrams |
| `multimedia-documents.nix` | Calibre, PDF tools |
| `utilities.nix` | Monitoring, compression, antivirus, offline reader |
| `utilities-cli.nix` | Command line and security tools |
| `utilities-science.nix` | GeoGebra, plotting, QGIS |
| `utilities-advanced.nix` | Electronics, flashing, password cracking, 3D printing |
| `files.nix` | Backup, transfer, encryption, file search; LocalSend (opens its port) |
| `syncthing.nix` | Syncthing and its ports |
| `torrent.nix` | qBittorrent, Transmission |
| `torrent-ports.nix` | Incoming torrent peer ports |
| `games-all.nix` | The four `games-*` bundles |
| `games-launchers.nix` | Steam (opens Remote Play and transfer ports), Heroic, Lutris, GameMode, ntsync |
| `games-emulators.nix` | Console and computer emulators |
| `games-minecraft.nix` | Prism Launcher and map tools |
| `games-native.nix` | Free games, KDE games |
| `dev-all.nix` | The `dev-*` bundles below (Clang, WebAssembly, embedded compilers and libraries live in the devshells) |
| `dev-base.nix` | GCC and base build tools, Git |
| `dev-cpp.nix` | C/C++ build systems, caching, quality, debugging |
| `dev-python.nix` | Python 3.13 environment |
| `dev-rust.nix` / `dev-go.nix` / `dev-dotnet.nix` | Language toolchains |
| `dev-qt.nix` | Qt Creator, KDE development tools |
| `dev-ide.nix` | VS Code, Pragtical |
| `dev-tools.nix` | Review tools, Postman, benchmarks |
| `dev-databases.nix` | SQLite, PostgreSQL, MariaDB, Valkey |
| `dev-modeling.nix` | Godot, Ogre, Blender, FreeCAD |
| `dev-graphics.nix` | Vulkan and OpenGL diagnostics, Mesa OpenCL |
| `dev-docs.nix` | Man pages, Doxygen, Zola, NixOS manuals |
| `dev-nix.nix` | Nix cache, pinning and inspection tools |
| `docker.nix` | Docker and Compose, ports of the default bridge on 127.0.0.1 |
| `virtualization.nix` | KVM/libvirt host, MicroVM host, aarch64-linux emulation |
| `network-servers.nix` | Nginx, Caddy, Traefik, HAProxy packages (services stay off) |
| `ai.nix` | Ollama, llama.cpp, vLLM |
