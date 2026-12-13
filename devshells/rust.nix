{ pkgs }:

pkgs.mkShell {
  packages = with pkgs; [
    cargo
    rustc
    rustfmt
    clippy
    rust-analyzer
    cargo-nextest
    cargo-audit
    pkg-config
  ];

  buildInputs = with pkgs; [
    openssl
  ];

  shellHook = ''
    echo "Welcome to your Nix-managed Rust environment!"
    rustc --version
    cargo --version
  '';
}
