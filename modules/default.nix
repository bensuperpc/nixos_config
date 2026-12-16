{ lib, ... }:
{
  imports = [
    ./drivers
    ./impermanence
    ./microvm
    ./power-management.nix
    ./secureboot.nix
    ./snapper.nix
    ./tpm.nix
  ];

  config.nixpkgs.config.allowUnfreePredicate = import ../lib/unfree-predicate.nix lib;
}
