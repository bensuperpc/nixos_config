{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    vulkan-tools
    vulkan-cts
    renderdoc
    mesa-demos
    virtualgl
  ];

  hardware.graphics.extraPackages = [ pkgs.mesa.opencl ];
}
