{
  lib,
  pkgs,
  pkgsSets,
  ...
}:
{
  environment.systemPackages =
    (with pkgs; [
      # Editing
      video-compare
      kdePackages.kdenlive
      # openshot-qt
      shotcut
      # natron # Broken

      obs-studio-plugins.obs-vkcapture

      # Playback
      qmplay2
      mpvc
      haruna
      vlc
      vlc-bittorrent
      # webtorrent_desktop

      # Codecs
      ffmpeg-full
      svt-av1
      rav1e
      rav1d
      libaom
      vvenc
      libvpx
      xeve
      xevd
      av1an
      ab-av1
      libcamera
      openjph
      x264
      x265
      libheif
      libde265

      # Conversion
      handbrake
      video2x

      # Optical media and downloaders
      mkvtoolnix
      libaacs
      yt-dlp
      gallery-dl
      video-downloader
      media-downloader
    ])
    ++ lib.optional (pkgs ? svt-av1-hdr) pkgs.svt-av1-hdr
    ++ (with pkgsSets.stable-2605; [
      subtitleedit # Removed from nixpkgs after 26.05 (GTK 2)
      # losslesscut
    ]);

  programs.obs-studio = {
    enable = lib.mkDefault true;
    plugins = with pkgs.obs-studio-plugins; [
      obs-vkcapture
      obs-pipewire-audio-capture
      obs-backgroundremoval
    ];
  };
}
