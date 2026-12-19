{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.godot
    pkgs.blender
    pkgs.freecad
    pkgs.meshlab
  ];
}
