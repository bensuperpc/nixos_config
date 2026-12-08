# Development Shells

Defined in `devshells/`, one isolated environment per stack.

```bash
nix develop              # tools for this repository
nix develop .#gcc        # GCC 16 + CMake/GDB/Ninja toolchain
```

| Devshell        | Description                                                                  |
| --------------- | ---------------------------------------------------------------------------- |
| `.#default`     | Colmena, sops, age, ssh-to-age, mkpasswd, jq, linters                        |
| `.#gcc`         | GCC 16 + CMake/GDB/Ninja toolchain, Protocol Buffers                         |
| `.#gcc-arm64`   | GCC 16 cross-compiler to aarch64-linux, CMake toolchain file, qemu-user, GDB |
| `.#gcc-riscv64` | Same as `gcc-arm64`, to riscv64-linux                                        |
| `.#clang`       | Clang/LLVM + CMake/LLDB/Ninja, lld, clang-tools, Protocol Buffers            |
| `.#qt6`         | Qt6 + CMake/GCC 16/GDB/Ninja toolchain                                       |
| `.#raylib`      | raylib + raylib-cpp C++ game development                                     |
| `.#wasm`        | WebAssembly: Emscripten, wasmi, wasmer                                       |
| `.#embedded`    | Low-level and embedded: tinycc, sdcc, nasm, byacc, dtc                       |
| `.#esp32-riscv` | ESP-IDF environment (FHS) for ESP32-C5/C6, first run `esp-idf/install.sh`    |
| `.#python313`   | Python 3.13 with data, ML, CAN, testing and web libraries, ruff, pyright     |
| `.#python2`     | Python 2 toolchain (from NixOS 26.05, removed in 26.11)                      |
| `.#rust`        | cargo, rustc, clippy, rust-analyzer                                          |
| `.#java`        | jdk21, maven, gradle                                                         |

With `direnv`, put `use flake .#qt6` in a `.envrc` and run `direnv allow` to enter the shell automatically.
