# Development shells

Defined in `devshells/`, one isolated environment per stack.

```bash
nix develop              # tools for this repository
nix develop .#gcc        # GCC 16 + CMake/GDB/Ninja toolchain
```

| Devshell          | Description                                                                                          |
| ----------------- | ---------------------------------------------------------------------------------------------------- |
| `.#default`       | Colmena, nixos-anywhere, sops, age, ssh-to-age, mkpasswd, jq, linters, gitleaks, actionlint          |
| `.#gcc`           | GCC 16 + CMake/GDB/Ninja toolchain, Protocol Buffers, BS::thread_pool, fff                           |
| `.#gcc-arm64`     | GCC 16 cross-compiler to aarch64-linux, CMake toolchain file, qemu-user, GDB                         |
| `.#gcc-riscv64`   | Same as `gcc-arm64`, to riscv64-linux                                                                |
| `.#gcc-mingw`     | GCC 16 cross-compiler to Windows x86_64 (msvcrt), Wine on x86_64                                     |
| `.#clang`         | Clang/LLVM + CMake/LLDB/Ninja, lld, clang-tools, Protocol Buffers, BS::thread_pool, fff              |
| `.#qt6`           | Qt6 + CMake/GCC 16/GDB/Ninja toolchain                                                               |
| `.#raylib`        | raylib + raylib-cpp C++ game development                                                             |
| `.#voxel`         | `raylib` shell + FastNoise2 and libnbt++                                                             |
| `.#vulkan`        | Vulkan headers, loader, validation layers, glslc, SDL3, GLFW, GLM                                    |
| `.#wasm`          | WebAssembly: Emscripten, wasmi, wasmer                                                               |
| `.#embedded`      | Low-level and embedded: tinycc, sdcc, nasm, byacc, dtc                                               |
| `.#embedded-arm`  | ARM Cortex-M and Raspberry Pi Pico: arm-none-eabi GCC, pico-sdk, picotool, OpenOCD, probe-rs, stlink |
| `.#avr`           | AVR / Arduino: avr-gcc, avr-libc, avrdude                                                            |
| `.#esp32-riscv`   | ESP-IDF environment (FHS) for ESP32-C5/C6, first run `esp-idf/install.sh`                            |
| `.#python`        | Python 3.14 with data, CAN, testing and web libraries, ruff, pyright, uv                             |
| `.#python-ml`     | Python 3.14 with torch (CPU), transformers, datasets, peft, trl, unsloth (x86_64), uv                |
| `.#python2`       | Python 2 toolchain (from NixOS 26.05, removed in 26.11)                                              |
| `.#rust`          | cargo, rustc, clippy, rust-analyzer, cargo-nextest, cargo-audit, OpenSSL                             |
| `.#go`            | go, gopls, delve, golangci-lint                                                                      |
| `.#node`          | Node.js 24, pnpm                                                                                     |
| `.#java`          | jdk21, maven, gradle                                                                                 |

With `direnv`, put `use flake .#qt6` in a `.envrc` and run `direnv allow` to enter the shell automatically.
This repository has its own `.envrc` for the default shell.

## Offline use

Hosts with `apps/dev` have `gcc` and `rust` preinstalled, to add a shell, edit [devshells.nix](../apps/dev/devshells.nix).

```bash
nix develop --offline nixos-config#gcc
```

For any other shell, save it to a profile first:

```bash
nix develop .#qt6 --profile ~/.local/state/nix/profiles/dev-qt6   # online
nix develop --offline ~/.local/state/nix/profiles/dev-qt6          # offline
```

Project dependencies (crates, Maven, pip...) are not included.
