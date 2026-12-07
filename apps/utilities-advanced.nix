{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Electronics
    kicad
    openboardview

    # Flashing and embedded buses
    qFlipper
    rpi-imager
    arduino
    avrdude
    openocd
    esptool
    platformio
    can-utils
    pioasm

    # Password cracking (security auditing and recovery only)
    cracklib
    hashcat

    # 3D printing
    prusa-slicer
    klipper
    orca-slicer
    # cura
    # curaengine
  ];
}
