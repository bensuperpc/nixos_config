{
  lib,
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    docker
    docker-compose
    docker-buildx
    docker-color-output
    lazydocker
    compose2nix
    dive
  ];

  environment.persistence."/persist".directories = [
    "/var/lib/docker"
    "/var/lib/containers"
  ];

  virtualisation = {
    containers.enable = lib.mkDefault true;
    docker = {
      enable = lib.mkDefault true;
      enableOnBoot = lib.mkDefault true;
      autoPrune = {
        randomizedDelaySec = "45min";
        enable = lib.mkDefault true;
        dates = "weekly";
      };
      # Publish container ports on 127.0.0.1 only (Docker's default is every interface).
      daemon.settings = {
        ip = lib.mkDefault "127.0.0.1";
        default-network-opts.bridge."com.docker.network.bridge.host_binding_ipv4" =
          lib.mkDefault "127.0.0.1";
      };
    };
  };
}
