{ pkgs }:

pkgs.mkShellNoCC {
  packages = [
    pkgs.pkgsCross.avr.buildPackages.gcc
    pkgs.avrdude
    pkgs.gnumake
  ];

  # Nix hardening flags do not apply to bare metal
  hardeningDisable = [ "all" ];

  shellHook = ''
    echo "Welcome to your Nix-managed AVR environment!"
    avr-gcc --version | head -n 1
  '';
}
