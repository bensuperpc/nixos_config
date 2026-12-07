{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    wireshark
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
}
