{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    prismlauncher
    mcaselector
    worldpainter
  ];

  fonts.packages = [ pkgs.minecraftia ];
}
