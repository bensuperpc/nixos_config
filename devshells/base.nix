{ pkgs, colmena }:

pkgs.mkShellNoCC {
  packages = [
    colmena
  ]
  ++ (with pkgs; [
    sops
    age
    ssh-to-age
    mkpasswd
    jq
    nixfmt-tree
    deadnix
    statix
    gitleaks
    actionlint
    nixos-anywhere
  ]);
}
