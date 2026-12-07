{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    ripgrep
    ripgrep-all
    # pwgen # Abandoned
    fd
    jq
    yq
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
    kernel-hardening-checker

    # Security
    # bitwarden-desktop
    # bitwarden-cli
    osslsigncode
    openssl
  ];
}
