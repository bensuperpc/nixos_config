{ lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    stdmanpages
    llvm-manpages
    clang-manpages
    man-pages
    man-pages-posix
    doxygen
    zola
    mermaid-cli
  ];

  documentation = {
    enable = lib.mkDefault true;
    dev.enable = lib.mkDefault true;
    doc.enable = lib.mkDefault false;
    info.enable = lib.mkDefault false;
    man.enable = lib.mkDefault true;
    nixos.enable = lib.mkDefault true;
  };
}
