{ lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # System
    # nvtopPackages.intel
    htop
    bottom
    lm_sensors
    kiwix

    # Data recovery
    testdisk
    ddrescue

    # Compression
    zip
    unar
    unzip
    lz4
    minizip-ng
    _7zz
  ];

  # btop to add CPU/GPU monitoring
  # Also need: boot.kernelModules = [ "kvm-intel" "coretemp" "msr" "intel_rapl_msr" "intel_rapl_common" ]; # k10temp for AMD
  # security.wrappers.btop = {
  #   owner = "root";
  #   group = "root";
  #   capabilities = "cap_perfmon,cap_sys_rawio,cap_sys_admin+ep";
  #   source = "${pkgs.btop}/bin/btop";
  # };

  environment.persistence."/persist".directories = [ "/var/lib/clamav" ];

  services.clamav.updater.enable = lib.mkDefault true;
}
