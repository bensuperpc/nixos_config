{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    cryptsetup
    pciutils
    usbutils
    wget
    btop
  ];

  programs = {
    git.enable = true;

    nh = {
      enable = true;
      flake = "github:bensuperpc/nixos_config";
    };
  };
}
