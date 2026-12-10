{ lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    openvpn
    wireguard-tools
    inetutils
    ethtool
    dig
    iperf3
    nmap
    traceroute
    sshx
    weechat
  ];

  programs.wireshark = {
    enable = lib.mkDefault true;
    package = pkgs.wireshark;
  };

  environment.persistence."/persist".directories = [ "/var/lib/tailscale" ];

  services.tailscale = {
    enable = lib.mkDefault true;
    openFirewall = lib.mkDefault true;
  };
}
