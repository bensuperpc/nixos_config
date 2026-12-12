# Packages only: enable a server with services.<name>.enable on the host.
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    nginx
    caddy
    traefik
    haproxy
    sslh
  ];
}
