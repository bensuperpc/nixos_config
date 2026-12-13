{ pkgs }:

let
  local = import ../pkgs pkgs;
in
pkgs.mkShell {
  inputsFrom = [ (import ./raylib.nix { inherit pkgs; }) ];

  buildInputs = [
    local.fastnoise2
    local.libnbtplusplus
    pkgs.zlib
  ];
}
