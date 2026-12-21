{ lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    llvm-manpages
    clang-manpages
    man-pages
    man-pages-posix
    doxygen
    zola
    mermaid-cli
    graphviz
    help2man
  ];

  documentation = {
    enable = lib.mkDefault true;
    dev.enable = lib.mkDefault true;
    doc.enable = lib.mkDefault false;
    info.enable = lib.mkDefault true;
    man.enable = lib.mkDefault true;
    nixos.enable = lib.mkDefault true;
  };
}
