{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    shellcheck
    codechecker
    gource
    lazygit
    commitizen
    postman

    # Benchmark
    stress-ng
    phoronix-test-suite
    perf
  ];
}
