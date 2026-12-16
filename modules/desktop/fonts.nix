{ pkgs, ... }:
{
  fonts = {
    fontconfig.enable = true;
    enableDefaultPackages = true;
    # More info: https://nixos.wiki/wiki/Fonts
    packages = with pkgs; [
      noto-fonts
      noto-fonts-cjk-serif
      noto-fonts-lgc-plus
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
    ];
  };
}
