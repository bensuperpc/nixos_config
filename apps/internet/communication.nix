{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Chat and voice
    discord
    telegram-desktop
    signal-desktop
    element-desktop
    # neochat # Unsafe due olm dependency
    weechat
    mumble

    # Mail
    thunderbird
  ];
}
