{ lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    openvpn
    wireguard-tools
    inetutils
    sshfs
    ethtool
    dig
    iperf3
    nmap
    traceroute
    whois
    socat
    tcpdump
    mosh
    sshx
    ipcalc
    wakeonlan
    tigervnc
  ];

  programs = {
    iftop.enable = lib.mkDefault true;
    mtr.enable = lib.mkDefault true;
    wireshark = {
      enable = lib.mkDefault true;
      package = pkgs.wireshark;
    };
  };
}
