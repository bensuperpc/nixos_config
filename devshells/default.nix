{
  pkgsSets,
  colmena,
  ...
}:
let
  stable = pkgsSets.stable-2611;
  inherit (pkgsSets) unstable;
in
{
  default = import ./base.nix {
    pkgs = stable;
    inherit colmena;
  };
  qt6 = import ./qt6.nix { pkgs = stable; };
  gcc = import ./gcc.nix { pkgs = stable; };
  gcc-arm64 = import ./gcc-cross.nix {
    pkgs = stable;
    cross = stable.pkgsCross.aarch64-multiplatform;
  };
  gcc-riscv64 = import ./gcc-cross.nix {
    pkgs = stable;
    cross = stable.pkgsCross.riscv64;
  };
  gcc-mingw = import ./gcc-mingw.nix { pkgs = stable; };
  clang = import ./clang.nix { pkgs = stable; };
  wasm = import ./wasm.nix { pkgs = stable; };
  embedded = import ./embedded.nix { pkgs = stable; };
  embedded-arm = import ./embedded-arm.nix { pkgs = stable; };
  avr = import ./avr.nix { pkgs = stable; };
  esp32-riscv = import ./esp32-riscv.nix { pkgs = stable; };
  python = import ./python.nix { pkgs = stable; };
  python-ml = import ./python-ml.nix { pkgs = stable; };
  # Python 2 was removed from 26.11
  python2 = import ./python2.nix { pkgs = pkgsSets.stable-2605; };
  rust = import ./rust.nix { pkgs = stable; };
  java = import ./java.nix { pkgs = stable; };
  go = import ./go.nix { pkgs = stable; };
  node = import ./node.nix { pkgs = stable; };
  vulkan = import ./vulkan.nix { pkgs = stable; };
  raylib = import ./raylib.nix { pkgs = unstable; };
  voxel = import ./voxel.nix { pkgs = unstable; };
}
