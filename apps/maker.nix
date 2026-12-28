{ lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Electronics
    kicad
    openboardview
    ngspice

    # Flashing and embedded buses
    android-tools
    rpi-imager
    arduino-ide
    avrdude
    openocd
    esptool
    platformio
    can-utils
    pioasm
    tio
    picocom
    srecord

    # 3D design and printing
    freecad
    meshlab
    openscad
    prusa-slicer
    klipper
    orca-slicer
    # cura
    # curaengine
  ];

  services.udev.packages = with pkgs; [
    openocd
    picotool
    platformio-core.udev
    probe-rs-tools
    stlink
  ];

  hardware.flipperzero.enable = lib.mkDefault true;

  # Logic analyzers (sigrok udev rules).
  programs.pulseview.enable = lib.mkDefault true;
}
