{
  imports = [ ../../apps/virtualization/docker.nix ];
  systemd.sleep.settings.Sleep.AllowSuspend = false;
}
