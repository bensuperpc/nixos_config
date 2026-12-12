{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    ripgrep
    ripgrep-all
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
    llmfit
    colorls
    xxhash
    libxml2 # xmllint
    jhead
    parsync
    internetarchive

    # Security
    # bitwarden-desktop
    # bitwarden-cli
    osslsigncode
    openssl
  ];
}
