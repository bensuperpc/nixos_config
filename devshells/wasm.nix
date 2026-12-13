{ pkgs }:

pkgs.mkShell {
  packages = with pkgs; [
    emscripten
    wasmi
    wasmer
    cmake
    ninja
  ];

  shellHook = ''
    export EM_CACHE="''${XDG_CACHE_HOME:-$HOME/.cache}/emscripten/${pkgs.emscripten.version}"
    echo "Welcome to your Nix-managed WebAssembly environment!"
    emcc --version | head -n 1
  '';
}
