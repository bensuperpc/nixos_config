{ pkgs }:

pkgs.mkShell {
  packages = with pkgs; [
    nodejs
    pnpm
    python3
  ];

  shellHook = ''
    echo "Welcome to your Nix-managed Node.js environment!"
    node --version
  '';
}
