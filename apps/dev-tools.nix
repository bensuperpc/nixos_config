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
    osv-scanner

    # Benchmark
    stress-ng
    hyperfine
    phoronix-test-suite
    perf
  ];
}
