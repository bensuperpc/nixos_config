{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.godot
    pkgs.ogre
    pkgs.blender
    pkgs.freecad
    pkgs.meshlab
  ];
}
