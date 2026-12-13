{ pkgs }:

pkgs.mkShell {
  nativeBuildInputs = with pkgs; [
    cmake
    ninja
    pkg-config
    shaderc
    glslang
  ];

  packages = with pkgs; [
    gdb
    vulkan-tools
  ];

  buildInputs = with pkgs; [
    vulkan-headers
    vulkan-loader
    vulkan-validation-layers
    sdl3
    glfw
    glm
  ];

  VK_ADD_LAYER_PATH = "${pkgs.vulkan-validation-layers}/share/vulkan/explicit_layer.d";

  shellHook = ''
    echo "Welcome to your Nix-managed Vulkan environment!"
    glslc --version | head -n 1
  '';
}
