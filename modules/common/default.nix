{ ... }:
{
  imports = [
    ./boot.nix
    ./environment.nix
    ./firmware.nix
    ./kernel.nix
    ./locales.nix
    ./tools.nix
    ./user.nix
    ./network
    ./nixos
    ./services
  ];
}
