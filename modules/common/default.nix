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
    ./secrets.nix
    ./deploy.nix
    ./network
    ./nix
    ./services
  ];
}
