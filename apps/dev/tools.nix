{ pkgs, pkgsSets, ... }:
{
  environment.systemPackages = with pkgs; [
    shellcheck
    shfmt
    actionlint
    hadolint
    gitleaks
    gource
    kdiff3
    lazygit
    glab
    git-absorb
    git-cliff
    git-filter-repo
    pkgsSets.stable-2611.commitizen
    bruno
    just
    watchexec
    xh
    scc
    osv-scanner
    kdePackages.umbrello
    kdePackages.lokalize

    # Benchmark
    stress-ng
    fio
    hyperfine
    phoronix-test-suite
    perf
  ];
}
