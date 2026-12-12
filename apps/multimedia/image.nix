{ pkgs, pkgsSets, ... }:
{
  environment.systemPackages =
    (with pkgs; [
      # Editing and animation
      krita
      gimp
      imagemagick
      darktable
      inkscape
      rawtherapee
      upscayl
      pencil2d
      pixelorama
      synfigstudio
      scribus
      tiled

      # Management and formats
      digikam
      photoprism
      vipsdisp
      libjpeg-tools
      libavif
      libwebp
      libjxl
      librsvg
      oxipng
      mediainfo
      exiftool
      tesseract

      # Plotting and diagrams
      gnuplot
      graphviz
      drawio
    ])
    # Fails to build against phonon 4.12 on 26.11 and unstable
    ++ [ pkgsSets.stable-2605.kphotoalbum ];
}
