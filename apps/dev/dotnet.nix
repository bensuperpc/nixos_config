{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    mono
    dotnet-sdk_10
  ];
}
