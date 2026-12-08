{ lib, ... }:
{
  programs.pandoc.enable = lib.mkDefault true;
}
