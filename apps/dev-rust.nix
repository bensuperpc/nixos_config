{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    rustc
    cargo
    rustfmt
    clippy
    bugstalker
    uutils-coreutils
  ];
}
