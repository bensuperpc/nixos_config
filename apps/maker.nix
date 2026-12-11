{ lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Electronics
    kicad
    openboardview

    # Flashing and embedded buses
    rpi-imager
    arduino
    avrdude
    openocd
    esptool
    platformio
    can-utils
    pioasm
    tio
    picocom
    srecord

    # 3D printing
    prusa-slicer
    klipper
    orca-slicer
    # cura
    # curaengine
  ];

  hardware.flipperzero.enable = lib.mkDefault true;
}
