{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.myConfig.gui.fonts;

  defaultFonts = with pkgs; [
    noto-fonts
    noto-fonts-cjk-serif
    noto-fonts-lgc-plus
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
  ];
in
{
  options.myConfig.gui.fonts = {
    enable = lib.mkEnableOption "Noto fonts and fontconfig" // {
      default = true;
    };
  };

  config = lib.mkIf cfg.enable {
    fonts = {
      fontconfig.enable = true;
      enableDefaultPackages = true;
      # More info: https://nixos.wiki/wiki/Fonts
      packages = defaultFonts;
    };
  };
}
