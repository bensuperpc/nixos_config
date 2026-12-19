{ lib, ... }:
{
  imports = [
    ./drivers
    ./impermanence
    ./microvm
    ./secureboot.nix
    ./snapper.nix
    ./tpm.nix
  ];

  config.nixpkgs.config.allowUnfreePredicate = import ../lib/unfree-predicate.nix lib;
}
