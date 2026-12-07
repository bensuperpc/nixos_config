{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    autoconf
    automake
    binutils
    bison
    debugedit
    fakeroot
    file
    flex
    gcc
    gettext
    groff
    libtool
    m4
    gnumake
    cmake
    pkgconf
    texinfo
    ninja
  ];
}
