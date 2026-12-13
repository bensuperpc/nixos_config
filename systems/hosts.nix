# Inventory: one entry here and one systems/<name>/ folder per PC.
# Optional fields: ip (Colmena deployment), port, deployUser, channel ("unstable", "stable-2611" or "stable-2605").
{
  server-1-m710q = {
    ip = "192.168.1.26";
    deployUser = "bensuperpc";
  };
  celestia = {
    ip = "192.168.1.179";
    deployUser = "deploy";
  };

  # Not installed yet.
  # rainbow-dash.ip = "192.168.1.112";
  # fluttershy.ip = "192.168.1.32";
  # luna = { };
  # pinkie-pie = { };
}
