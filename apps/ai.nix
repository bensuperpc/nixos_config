{ lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    llama-cpp
    whisper-cpp-vulkan
    # vllm
    # open-webui
  ];

  services.ollama = {
    enable = lib.mkDefault true;
    package = pkgs.ollama-vulkan;
  };

  environment.persistence."/persist".directories = [ "/var/lib/private/ollama" ];
}
