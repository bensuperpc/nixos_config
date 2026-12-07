{
  config,
  lib,
  ...
}:

let
  cfg = config.myConfig.system.tpm;
in
{
  options.myConfig.system.tpm = {
    enable = lib.mkEnableOption "TPM 2.0 support";
  };

  config = lib.mkIf cfg.enable {
    security.tpm2.enable = true;
    boot.initrd.availableKernelModules = [
      "tpm_tis"
      "tpm_crb"
    ];
  };
}
