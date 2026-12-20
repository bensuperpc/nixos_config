{
  inputs,
  lib,
  pkgs,
  ...
}:
{
  imports = [ inputs.nix-index-database.nixosModules.nix-index ];

  environment.systemPackages = with pkgs; [
    ripgrep
    ripgrep-all
    file
    # pwgen # Abandoned
    fd
    dust
    procs
    lnav
    jq
    yq
    miller
    sd
    duf
    hexyl
    pv
    glow
    dos2unix
    fdupes
    help2man
    jp2a
    colorls
    xxhash
    libxml2 # xmllint
    jhead
    parsync
    internetarchive
    parallel
    xdelta
    lsof
    uutils-coreutils
    progress

    # Security
    # bitwarden-desktop
    # bitwarden-cli
    osslsigncode
    openssl
  ];

  programs = {
    nix-ld.enable = lib.mkDefault true;
    nix-index-database.comma.enable = lib.mkDefault true;
  };
}
