{ pkgs }:

let
  # Submodules bring TinyUSB (USB serial, HID...)
  pico-sdk = pkgs.pico-sdk.override { withSubmodules = true; };
in
pkgs.mkShell {
  packages = with pkgs; [
    gcc-arm-embedded
    cmake
    ninja
    python3
    picotool
    openocd
    probe-rs-tools
    stlink
  ];

  PICO_SDK_PATH = "${pico-sdk}/lib/pico-sdk";

  shellHook = ''
    echo "Welcome to your Nix-managed ARM Cortex-M / Pico environment!"
    arm-none-eabi-gcc --version | head -n 1
  '';
}
