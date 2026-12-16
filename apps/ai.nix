{ lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Inference
    llama-cpp
    llama-cpp-vulkan
    ollama-cpu
    whisper-cpp-vulkan
    stable-diffusion-cpp-vulkan
    strata-cli
    # vllm

    # Chat and agents
    open-webui
    kdePackages.alpaka
    aichat
    opencode
    opencode-desktop
    mcp-nixos

    # Speech
    handy
    piper-tts

    # PDF and Office support is optional upstream
    (markitdown.overridePythonAttrs (old: {
      dependencies = old.dependencies ++ python3Packages.markitdown.optional-dependencies.all;
    }))
  ];

  services.ollama = {
    enable = lib.mkDefault true;
    package = pkgs.ollama-vulkan;
  };

  environment.persistence."/persist".directories = [ "/var/lib/private/ollama" ];
}
