{
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    ollama-vulkan
    llama-cpp
    vllm
  ];
}
