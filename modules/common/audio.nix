{
  config,
  lib,
  pkgs,
  ...
}:

{
  config = lib.mkIf (config.myConfig.gui.desktop != "none") {
    environment.systemPackages = with pkgs; [
      pipewire.jack
    ];
    security.rtkit.enable = true;
    services.pulseaudio.enable = false;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      wireplumber.enable = true;
    };
  };
}
