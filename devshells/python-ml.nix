{ pkgs }:

let
  my-python = pkgs.python314.withPackages (
    ps: with ps; [
      # Data science
      numpy
      pandas
      matplotlib
      scikit-learn
      scipy

      # LLM (CPU only)
      transformers
      datasets
      peft
      trl
      torch
    ]
    # ++ pkgs.lib.optionals pkgs.stdenv.hostPlatform.isx86_64 [ ps.unsloth ]
  );
in
pkgs.mkShell {
  packages = [
    my-python
    pkgs.uv
    pkgs.ruff
  ];

  shellHook = ''
    echo "Welcome to your Nix-managed Python ML environment!"
    python --version
  '';
}
