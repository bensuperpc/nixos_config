{ pkgs }:

pkgs.mkShell {
  packages = with pkgs; [
    go
    gopls
    delve
    golangci-lint
  ];

  # Delve cannot debug cgo code built with _FORTIFY_SOURCE
  hardeningDisable = [ "fortify" ];

  shellHook = ''
    echo "Welcome to your Nix-managed Go environment!"
    go version
  '';
}
