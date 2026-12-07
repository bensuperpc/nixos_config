{
  lib,
  ...
}:
{
  imports = [
    ./common
    ./drivers
    ./gui
    ./microvm
  ];

  config = {
    nixpkgs.hostPlatform = "x86_64-linux";

    nixpkgs.config.allowUnfreePredicate = import ../lib/unfree-predicate.nix lib;
  };
}
