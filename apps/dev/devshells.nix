{ inputs, pkgs, ... }:
let
  shells = inputs.self.devShells.${pkgs.stdenv.hostPlatform.system};
in
{
  system.extraDependencies = [
    shells.gcc.inputDerivation
    shells.rust.inputDerivation
  ]
  # needed to evaluate the flake offline
  ++ map (input: input.outPath) (builtins.attrValues inputs);

  nix.registry.nixos-config.flake = inputs.self;
}
