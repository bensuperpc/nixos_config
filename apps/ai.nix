{ lib, pkgs, ... }:
{
  environment.systemPackages =
    (with pkgs; [
      # Inference
      llama-cpp-vulkan
      whisper-cpp-vulkan
      stable-diffusion-cpp-vulkan
      # vllm

      # Chat and agents
      open-webui
      kdePackages.alpaka
      aichat
      opencode
      opencode-desktop
      unsloth-desktop
      mcp-nixos
      llmfit

      # Speech
      handy
      piper-tts

      # PDF and Office support is optional upstream
      (markitdown.overridePythonAttrs (old: {
        dependencies = old.dependencies ++ python3Packages.markitdown.optional-dependencies.all;
      }))
    ])
    ++ lib.optional (pkgs ? strata-cli) pkgs.strata-cli;

  services.ollama = {
    enable = lib.mkDefault true;
    package = pkgs.ollama-vulkan;
  };

  environment.persistence."/persist".directories = [ "/var/lib/private/ollama" ];
}
