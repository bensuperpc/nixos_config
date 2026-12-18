{
  config,
  lib,
  ...
}:

let
  cfg = config.myConfig.system.impermanence;
  persistence = config.environment.persistence."/persist";
in
{
  options.myConfig.system.impermanence = {
    enable = lib.mkEnableOption "opt-in persistence via /persist";

    rollback = {
      enable = lib.mkEnableOption "Wipe the root subvolume back to its blank snapshot on every boot" // {
        default = true;
      };

      device = lib.mkOption {
        type = lib.types.str;
        default = "/dev/mapper/cryptroot";
        description = "Block device holding the btrfs filesystem (LUKS mapper name from lib/disko-presets.nix).";
      };

      rootSubvol = lib.mkOption {
        type = lib.types.str;
        default = "@root";
        description = "Name of the root subvolume that is recreated at each boot.";
      };

      blankSubvol = lib.mkOption {
        type = lib.types.str;
        default = "@root-blank";
        description = "Name of the read-only blank snapshot created by the disko postCreateHook.";
      };
    };
  };

  config = lib.mkMerge [
    {
      environment.persistence."/persist" = {
        inherit (cfg) enable;
        hideMounts = true;

        directories = [
          "/var/lib/nixos"
          "/var/lib/systemd/timers"
          "/var/lib/systemd/pstore"
          "/var/lib/lastlog"
          "/var/lib/logrotate"
        ]
        ++ lib.optional config.systemd.coredump.enable "/var/lib/systemd/coredump"
        ++ lib.optional config.services.upower.enable "/var/lib/upower"
        ++ lib.optional config.services.accounts-daemon.enable "/var/lib/AccountsService"
        ++ lib.optional config.services.hardware.bolt.enable "/var/lib/boltd"
        ++ lib.optional (config.security.acme.certs != { }) "/var/lib/acme"
        ++ lib.optional config.services.caddy.enable "/var/lib/caddy";

        files = [
          "/etc/machine-id"
          "/etc/adjtime"

          "/etc/ssh/ssh_host_ed25519_key"
          "/etc/ssh/ssh_host_ed25519_key.pub"
          "/etc/ssh/ssh_host_rsa_key"
          "/etc/ssh/ssh_host_rsa_key.pub"
        ];
      };
    }
    (lib.mkIf cfg.enable {
      fileSystems."/persist".neededForBoot = true;
      fileSystems."/var/log".neededForBoot = true;

      # logrotate replaces its state file on every run, which a single bind-mounted file does not survive.
      services.logrotate.extraArgs = [
        "--state"
        "/var/lib/logrotate/logrotate.status"
      ];

      security.sudo.extraConfig = ''
        Defaults lecture = never
      '';

      sops.age.sshKeyPaths = [ "/persist/etc/ssh/ssh_host_ed25519_key" ];

      system.activationScripts = {
        persistPrivateDirs = ''
          mkdir -p /persist/var/lib/private /persist/var/cache/private
          chmod 0700 /persist/var/lib/private /persist/var/cache/private
        '';
        createPersistentStorageDirs.deps = [ "persistPrivateDirs" ];
      };

      assertions = [
        {
          assertion = lib.any (d: d.directory == "/var/lib/nixos") persistence.directories;
          message = "impermanence: /var/lib/nixos must be persisted.";
        }
        {
          assertion = lib.any (f: f.file == "/etc/ssh/ssh_host_ed25519_key") persistence.files;
          message = "impermanence: /etc/ssh/ssh_host_ed25519_key must be persisted, sops decrypts with it.";
        }
      ];
    })
  ];
}
