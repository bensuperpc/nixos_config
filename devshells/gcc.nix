{ pkgs }:

let
  local = import ../pkgs pkgs;
in
pkgs.mkShell {
  nativeBuildInputs = with pkgs; [
    makeWrapper
  ];
  packages = with pkgs; [
    autoconf
    automake
    gnumake
    binutils
    bison
    groff
    m4
    cmake
    ninja
    valgrind
    gdb
    protobuf
    protobufc
    nanopb
    bashInteractive
  ];

  buildInputs = with pkgs; [
    gtest
    gbenchmark
    boost
    openssl
    local.bs-thread-pool
    local.fake-function-framework
  ];

  shellHook = ''
    echo "Welcome to your Nix-managed GCC environment!"
    gcc --version
  '';
}
