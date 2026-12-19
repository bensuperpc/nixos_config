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
    weechat
    ipcalc
    wakeonlan
  ];

  programs = {
    iftop.enable = lib.mkDefault true;
    mtr.enable = lib.mkDefault true;
    wireshark = {
      enable = lib.mkDefault true;
      package = pkgs.wireshark;
    };
  };

  environment.persistence."/persist".directories = [ "/var/lib/tailscale" ];

  services.tailscale = {
    enable = lib.mkDefault true;
    openFirewall = lib.mkDefault true;
  };
}
