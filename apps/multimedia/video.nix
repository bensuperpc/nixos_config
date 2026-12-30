{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Playback
    qmplay2
    mpvc
    kdePackages.dragon
    kdePackages.kamoso
    jellyfin-desktop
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
    ab-av1
    libcamera
    x264
    x265
    libde265

    # Conversion
    handbrake

    # Optical media
    mkvtoolnix
    libaacs
  ];

  # BitTorrent plugin for VLC: not in players.nix, to keep it off the minimal desktop.
  environment.sessionVariables.VLC_PLUGIN_PATH = "${pkgs.vlc-bittorrent}/lib";
}
