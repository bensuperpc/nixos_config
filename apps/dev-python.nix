{ pkgs, ... }:
{
  environment.systemPackages = [ pkgs.python313 ];
}
