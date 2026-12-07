{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    git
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

  home-manager.sharedModules = [
    (
      { lib, ... }:
      {
        programs.git.enable = lib.mkDefault true;
      }
    )
  ];
}
