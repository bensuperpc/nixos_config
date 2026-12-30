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
      video2x

      obs-studio-plugins.obs-vkcapture
    ])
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
