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
      synfigstudio

      # Management and formats
      digikam
      photoprism
      vipsdisp
      libjpeg-tools
      libavif
      libwebp
      libjxl
      librsvg
      mediainfo
      tesseract

      # Plotting and diagrams
      gnuplot
      graphviz
      drawio
    ])
    ++ [ pkgsSets.stable-2605.kphotoalbum ];
}
