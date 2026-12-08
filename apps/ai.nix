{ lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    llama-cpp
    vllm
  ];

  services.ollama = {
    enable = lib.mkDefault true;
    package = pkgs.ollama-vulkan;
  };

  environment.persistence."/persist".directories = [ "/var/lib/private/ollama" ];
}
