{ lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    dnsmasq
    virt-viewer
    qemu
    quickemu
    spice-gtk
  ];

  environment.persistence."/persist".directories = [
    "/var/lib/libvirt"
    "/var/lib/waydroid"
  ];

  programs.virt-manager.enable = lib.mkDefault true;

  virtualisation = {
    waydroid.enable = lib.mkDefault true;
    spiceUSBRedirection.enable = lib.mkDefault true;
    libvirtd = {
      enable = lib.mkDefault true;
      allowedBridges = [ "virbr0" ];
      qemu = {
        package = pkgs.qemu_kvm;
        vhostUserPackages = [ pkgs.virtiofsd ];
      };
    };
  };

  networking.firewall.interfaces.virbr0 = {
    allowedUDPPorts = [
      53
      67
    ];
    allowedTCPPorts = [ 53 ];
  };

  systemd.services.libvirtd.serviceConfig = {
    StateDirectory = "libvirt";
    RuntimeDirectory = "libvirt";
  };

  # Run and build aarch64 binaries through qemu-user.
  boot.binfmt = {
    emulatedSystems = [ "aarch64-linux" ];
    preferStaticEmulators = true;
  };

  microvm.host.enable = lib.mkDefault true;
}
