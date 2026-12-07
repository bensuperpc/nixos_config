{ pkgs, pkgsSets, ... }:
{
  environment.systemPackages =
    (with pkgs; [
      # Editing
      obs-studio
      video-compare
      kdePackages.kdenlive
      shotcut
      # natron # Broken

      # Playback
      qmplay2
      mpv
      mpvc
      haruna
      vlc
      vlc-bittorrent
      # webtorrent_desktop

      # Codecs
      ffmpeg-full
      svt-av1
      svt-av1-hdr
      rav1e
      rav1d
      libaom
      vvenc
      libvpx
      xeve
      xevd
      av1an
      libcamera
      openjph
      x264
      x265
      libheif
      libde265

      # Optical media and downloaders
      mkvtoolnix
      libaacs
      yt-dlp
      gallery-dl
      video-downloader
      media-downloader
    ])
    ++ (with pkgsSets.stable-2605; [
      subtitleedit
      video2x # Broken with GCC 16 on unstable
      handbrake
      # losslesscut
    ]);

  home-manager.sharedModules = [
    (
      { lib, ... }:
      {
        programs.mpv.enable = lib.mkDefault true;
      }
    )
  ];
}
