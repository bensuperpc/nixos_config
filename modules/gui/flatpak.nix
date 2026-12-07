{
  config,
  lib,
  ...
}:

let
  cfg = config.myConfig.gui.flatpak;
in
{
  options.myConfig.gui.flatpak = {
    enable = lib.mkEnableOption "Flatpak with declarative app management (nix-flatpak)" // {
      default = config.myConfig.gui.desktop != "none";
    };

    packages = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      example = [
        "com.obsproject.Studio"
        "org.videolan.VLC"
      ];
      description = "Flatpak application IDs to install declaratively.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.persistence."/persist".directories = [ "/var/lib/flatpak" ];

    services.flatpak = {
      enable = true;
      update.onActivation = true;
      inherit (cfg) packages;
    };
  };
}
