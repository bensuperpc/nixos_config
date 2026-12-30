{ pkgs, pkgsSets, ... }:
{
  environment.systemPackages = with pkgs; [
    # Compiler
    gcc

    # Cache and distributed builds
    ccache
    sccache
    distcc
    icecream

    # Build systems and linkers
    cmake
    meson
    mold
    gnumake

    # Quality
    gcovr
    cppcheck
    pkgsSets.stable-2611.codechecker
    clang-analyzer
    clang-tools
    include-what-you-use
    bear

    # Debugging
    gdb
    lldb
    rr
    ltrace
    valgrind
    heaptrack
    hotspot
    kdePackages.massif-visualizer
    bloaty
  ];
}
