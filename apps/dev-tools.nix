{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    shellcheck
    codechecker
    gource
    lazygit
    commitizen
    bruno
    just
    scc

    # Benchmark
    stress-ng
    hyperfine
    phoronix-test-suite
    perf
  ];
}
