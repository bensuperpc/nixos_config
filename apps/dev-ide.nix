{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    pragtical
  ];
}
