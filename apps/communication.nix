{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Chat and voice
    discord
    telegram-desktop
    signal-desktop
    element-desktop
    mumble

    # Mail
    thunderbird
  ];
}
