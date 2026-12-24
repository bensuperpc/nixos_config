# Inventory: one entry here and one systems/<name>/ folder per PC.
# Optional fields: ip (Colmena deployment), port, deployUser, channel ("unstable" or "stable-2611"),
# buildOnTarget (Colmena, default true: set false for hosts too small to build, they get the closure from this PC).
{
  server-1-m710q = {
    ip = "192.168.1.26";
    deployUser = "bensuperpc";
  };
  celestia = {
    ip = "192.168.1.179";
    deployUser = "deploy";
  };
  rainbow-dash = {
    ip = "192.168.1.253";
    deployUser = "deploy";
  };
  fluttershy = {
    ip = "192.168.1.138"; # Wi-Fi
    deployUser = "deploy";
    buildOnTarget = false;
  };

  # Not installed yet.
  # pi-zero2 = {
  #   ip = "192.168.1.60";
  #   deployUser = "deploy";
  #   buildOnTarget = false;
  # };
  # luna = { };
  # pinkie-pie = { };
}
