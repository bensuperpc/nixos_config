{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    restic
    rustic
    restic-browser
    resticprofile
  ];
}
