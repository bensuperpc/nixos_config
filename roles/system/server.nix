{
  imports = [
    ../../apps/network/tailscale.nix
    ../../apps/utilities/cli.nix
    ../../apps/utilities/system.nix
    ../../apps/virtualization/docker.nix
  ];
  systemd.sleep.settings.Sleep.AllowSuspend = false;
}
