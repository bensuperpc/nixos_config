{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Cache and distributed builds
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
    clang-analyzer
    clang-tools

    # Debugging
    gdb
    lldb
    ltrace
    valgrind
    heaptrack
    hotspot
  ];
}
