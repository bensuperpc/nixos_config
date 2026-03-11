{
  perSystem =
    {
      pkgs,
      pkgsSets,
      inputs',
      ...
    }:
    {
      formatter = pkgs.nixfmt-tree;

      packages = import ../pkgs pkgs;

      devShells = import ../devshells {
        inherit pkgsSets;
        inherit (inputs'.colmena.packages) colmena;
      };
    };
}
