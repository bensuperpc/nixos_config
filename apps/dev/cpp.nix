{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Compiler
    gcc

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
  ];
}
