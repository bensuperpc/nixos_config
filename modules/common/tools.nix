{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    cryptsetup
    pciutils
    usbutils
    wget
    btop
  ];

  programs.git.enable = true;

  # btop to add CPU/GPU monitoring
  # Also need: boot.kernelModules = [ "kvm-intel" "coretemp" "msr" "intel_rapl_msr" "intel_rapl_common" ]; # k10temp for AMD
  # security.wrappers.btop = {
  #   owner = "root";
  #   group = "root";
  #   capabilities = "cap_perfmon,cap_sys_rawio,cap_sys_admin+ep";
  #   source = "${pkgs.btop}/bin/btop";
  # };
}
