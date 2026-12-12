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
    nixpkgs.config.allowUnfreePredicate = import ../lib/unfree-predicate.nix lib;
  };
}
