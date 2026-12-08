{ lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    openvpn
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
}
