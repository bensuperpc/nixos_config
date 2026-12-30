{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Painting, vector and RAW
    krita
    inkscape
    darktable
    rawtherapee
    upscayl

    # Animation and pixel art
    pencil2d
    pixelorama
    synfigstudio
  ];
}
