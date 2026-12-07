# Must match the port set in each client (qBittorrent 6881, Transmission 51413 by default).
{
  networking.firewall = {
    allowedTCPPorts = [
      6881
      51413
    ];
    allowedUDPPorts = [
      6881
      51413
    ];
  };
}
