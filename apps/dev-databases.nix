{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    sqlite
    postgresql
    mariadb
    valkey
  ];
}
