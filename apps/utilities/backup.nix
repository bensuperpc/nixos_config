{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    restic
    rustic
    restic-browser
    resticprofile
    kdePackages.kbackup
    kdePackages.kup
  ];
}
