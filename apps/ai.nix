{
  lib,
  pkgs,
  pkgsSets,
  ...
}:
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
      pkgsSets.stable-2611.mcp-nixos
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
    package = pkgsSets.stable-2611.ollama-vulkan;
  };

  environment.persistence."/persist".directories = [ "/var/lib/private/ollama" ];
}
