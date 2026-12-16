{ pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [
    shellcheck
    codechecker
    shfmt
    actionlint
    hadolint
    gitleaks
    gource
    lazygit
    glab
    git-absorb
    git-cliff
    git-filter-repo
    commitizen
    bruno
    just
    watchexec
    xh
    scc
    osv-scanner

    # Benchmark
    stress-ng
    fio
    hyperfine
    phoronix-test-suite
    perf
  ];
  programs = {
    yazi.enable = lib.mkDefault true;
  };
}
