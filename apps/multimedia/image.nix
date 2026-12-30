{ pkgs, pkgsSets, ... }:
{
  environment.systemPackages =
    (with pkgs; [
      # Basic editing
      gimp
      imagemagick
      kdePackages.kolourpaint

      # Management and formats
      digikam
      photoprism
      vipsdisp
      kdePackages.koko
      kdePackages.kimageannotator
      libjpeg-tools
      libavif
      libwebp
      libjxl
      librsvg
      oxipng
      mediainfo
      exiftool
      jhead
      libheif
      openjph
    ])
    # Fails to build against phonon 4.12 on 26.11 and unstable
    ++ [ pkgsSets.stable-2605.kphotoalbum ];
}
