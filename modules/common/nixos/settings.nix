{ inputs, ... }:
{
  services.fstrim.enable = true;

  environment.etc.nixos-current-system-flake-src.source = inputs.self;

  system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;

  nix = {
    channel.enable = false;

    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      connect-timeout = 3;
      log-lines = 25;
      download-buffer-size = 268435456; # 256 MiB
      min-free = 268435456; # 256 MiB
      max-free = 1073741824; # 1 GiB

      max-jobs = "auto";
      cores = 0;
      http-connections = 48;
      max-substitution-jobs = 32;

      #build-dir = "/var/tmp";

      # Force all packages to be built from source, bypassing the binary cache
      # substituters = [ ];
      # trusted-public-keys = [ ];

      # Disable building local packages
      # fallback = false;

      trusted-users = [ "root" ];
    };

    # auto-optimise-store hardlinks the store synchronously after every
    # build, slowing each build down; this periodic timer does the same
    # deduplication asynchronously instead.
    optimise = {
      automatic = true;
      dates = [ "5:00" ];
      randomizedDelaySec = "45min";
    };
  };
}
