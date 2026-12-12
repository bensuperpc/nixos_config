{
  config,
  lib,
  ...
}:

{
  config = lib.mkIf (config.myConfig.gui.desktop != "none") {
    environment.persistence."/persist".directories = [ "/var/lib/flatpak" ];

    services.flatpak = {
      enable = true;
      update.onActivation = true;
    };
  };
}
