{ pkgs }:

let
  inherit (pkgs) lib;
  cross = pkgs.pkgsCross.mingw-msvcrt-x86_64;
  withWine = pkgs.stdenv.hostPlatform.isx86_64;
  toolchain = pkgs.writeText "mingw-toolchain.cmake" ''
    set(CMAKE_SYSTEM_NAME Windows)
    set(CMAKE_SYSTEM_PROCESSOR x86_64)
    set(CMAKE_C_COMPILER ${cross.stdenv.cc.targetPrefix}gcc)
    set(CMAKE_CXX_COMPILER ${cross.stdenv.cc.targetPrefix}g++)
    # Self-contained .exe, no MinGW DLL to ship
    set(CMAKE_EXE_LINKER_FLAGS_INIT -static)
    ${lib.optionalString withWine "set(CMAKE_CROSSCOMPILING_EMULATOR ${pkgs.wine64}/bin/wine)"}
  '';
in
cross.mkShell {
  nativeBuildInputs = [
    pkgs.cmake
    pkgs.ninja
  ]
  ++ lib.optional withWine pkgs.wine64;

  CMAKE_TOOLCHAIN_FILE = toolchain;

  shellHook = ''
    echo "Welcome to your Nix-managed Windows (MinGW) cross environment!"
    $CXX --version
  '';
}
