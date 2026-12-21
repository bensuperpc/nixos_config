{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    alacritty-graphics
    alacritty-theme
    terminator
    wezterm
    foot
    xterm
    kitty
    kdePackages.yakuake
  ];
}
