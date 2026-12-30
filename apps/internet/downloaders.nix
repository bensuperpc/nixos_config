{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    yt-dlp
    gallery-dl
    video-downloader
    media-downloader
  ];
}
