{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    shellcheck
    codechecker
    gource
    lazygit
    commitizen
    bruno

    # Reverse engineering
    ghidra
    imhex
    cutter

    # Benchmark
    stress-ng
    phoronix-test-suite
    perf
  ];
}
