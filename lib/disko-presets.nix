{
  device,
  diskName ? "nvme0n1",
  label ? "nixos",
}:

let
  btrfsOpts = [
    "compress=zstd:3"
    "noatime"
    "discard=async"
  ];
in
{
  disko.devices = {
    disk = {
      ${diskName} = {
        type = "disk";
        inherit device;
        content = {
          type = "gpt";
          partitions = {
            ESP = {
              label = "boot";
              name = "ESP";
              size = "1024M";
              type = "EF00";
              content = {
                type = "filesystem";
                format = "vfat";
                mountpoint = "/boot";
                # Keep the kernels, initrds, systemd-boot seed etc... Private to root.
                mountOptions = [
                  "fmask=0077"
                  "dmask=0077"
                ];
              };
            };
            luks = {
              size = "100%";
              label = "luks";
              content = {
                type = "luks";
                name = "cryptroot";
                extraOpenArgs = [
                ];
                extraFormatArgs = [
                  "--pbkdf"
                  "argon2id"
                  "--iter-time"
                  "15000"
                  "--key-size"
                  "512"
                ];
                settings = {
                  allowDiscards = true;
                  bypassWorkqueues = true;
                  crypttabExtraOpts = [
                    "tries=4"
                    "fido2-device=auto"
                    "tpm2-device=auto"
                    "token-timeout=45"
                  ];
                };
                content = {
                  type = "btrfs";
                  extraArgs = [
                    "-L"
                    label
                    "-f"
                  ];
                  postCreateHook = ''
                    set -euo pipefail

                    MNTPOINT=$(mktemp -d)
                    mount /dev/mapper/cryptroot "$MNTPOINT" -o subvol=/

                    btrfs subvolume snapshot -r "$MNTPOINT/@root" "$MNTPOINT/@root-blank"

                    umount "$MNTPOINT"
                    rmdir "$MNTPOINT"
                  '';
                  subvolumes = {
                    "@root" = {
                      mountpoint = "/";
                      mountOptions = btrfsOpts;
                    };

                    "@home" = {
                      mountpoint = "/home";
                      mountOptions = btrfsOpts;
                    };
                    "@home-snapshots" = {
                      mountpoint = "/home/.snapshots";
                      mountOptions = btrfsOpts;
                    };

                    "@nix" = {
                      mountpoint = "/nix";
                      mountOptions = btrfsOpts;
                    };

                    "@persist" = {
                      mountpoint = "/persist";
                      mountOptions = btrfsOpts;
                    };

                    "@log" = {
                      mountpoint = "/var/log";
                      mountOptions = btrfsOpts;
                    };
                  };
                };
              };
            };
          };
        };
      };
    };
  };
}
