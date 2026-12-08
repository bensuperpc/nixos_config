# Installation

You need a live USB with the NixOS installer. The commands use `server-1-m710q`, replace it with your host name.

A new host is a `systems/<name>/` folder with three files.

`hardware-configuration.nix` is generated below. `disko.nix`:

```nix
import ../../lib/disko-presets.nix {
  device = "/dev/disk/by-id/...";
}
```

`configuration.nix`:

```nix
_: {
  imports = [
    ./hardware-configuration.nix
    ./disko.nix
    ../../roles/family.nix
    ../../users/bensuperpc/system.nix
  ];

  myConfig = {
    drivers.gpu.intel = {
      enable = true;
      generation = "skylake";
    };
    system = {
      tpm.enable = true;
      impermanence.enable = true;
    };
  };

  system.stateVersion = "26.11";
}
```

The host is enrolled in sops-nix **before** the install (its SSH host key is generated from the live USB, [below](#enroll-the-host-in-sops-nix)), so the system is installed once, with its real role. It is added to `systems/hosts.nix` at the end of the enrollment.

## Disk

List the disks to find the target device:

```bash
ls -l /dev/disk/by-id/
```

Generate the hardware configuration, then remove `fileSystems`, `boot.initrd.luks.devices` and `swapDevices` from it (`disko.nix` handles them):

```bash
sudo nixos-generate-config --show-hardware-config > ./systems/server-1-m710q/hardware-configuration.nix
```

Flakes only see files tracked by git: `git add` every new or regenerated file under `systems/<host>/` before `disko` or `nixos-install`.

Set `device` in `systems/server-1-m710q/disko.nix` (e.g. `/dev/disk/by-id/nvme-SAMSUNG_...` or `/dev/nvme0n1`), then run this from the repository root. **It formats the entire target disk**, enter the LUKS passphrase when prompted (`--inputs-from .` uses the disko revision locked in `flake.lock`, the same as the module):

```bash
sudo nix run --extra-experimental-features "nix-command flakes" --inputs-from . disko -- --mode destroy,format,mount ./systems/server-1-m710q/disko.nix
```

## Enroll the host in sops-nix

sops-nix decrypts the host secrets with its SSH host key. Generate it (`/mnt/persist/etc/ssh` with `myConfig.system.impermanence.enable = true`, `/mnt/etc/ssh` without):

```bash
sudo mkdir -p /mnt/persist/etc/ssh
sudo ssh-keygen -t ed25519 -N "" -f /mnt/persist/etc/ssh/ssh_host_ed25519_key
```

**1. Get the age recipient**, on the target (live USB):

```bash
nix shell --extra-experimental-features "nix-command flakes" nixpkgs#ssh-to-age -c ssh-to-age -i /mnt/persist/etc/ssh/ssh_host_ed25519_key.pub
# age1...
```

The next steps run on the admin PC, from the repository root:

```bash
nix shell nixpkgs#sops nixpkgs#ssh-to-age nixpkgs#mkpasswd
export SOPS_AGE_KEY_FILE=~/.config/sops/age/keys.txt
HOST=server-1-m710q
IP=192.168.1.26
```

**2. Already installed host only** (e.g. key rotation): read the recipient over the network, after checking that both fingerprints match:

```bash
ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub          # on the target
ssh-keyscan -t ed25519 $IP 2>/dev/null | ssh-keygen -lf -  # on the PC
ssh-keyscan -t ed25519 $IP 2>/dev/null | ssh-to-age
```

**3. Add it to `.sops.yaml`**: an anchor under `keys` and a rule for the host file (**replace** the old key if the host was already listed):

```yaml
keys:
  - &admin_bensuperpc age1...
  - &server_1_m710q age1... # <- output of step 1

creation_rules:
  - path_regex: systems/server-1-m710q/secrets\.yaml$
    key_groups:
      - age:
          - *admin_bensuperpc
          - *server_1_m710q
```

**4. Create or re-encrypt `systems/$HOST/secrets.yaml`** (one file per host, readable by the admin key and that host only):

```bash
# New file: print the password hash, then paste it in the editor as
#   bensuperpc:
#     password: "<hash>"
mkpasswd -m yescrypt
sops edit systems/$HOST/secrets.yaml

# Existing file (reinstall, host key change): re-encrypt for the new recipient
sops updatekeys -y systems/$HOST/secrets.yaml
```

Check that the new recipient is listed and that the admin key still decrypts:

```bash
grep 'recipient:' systems/$HOST/secrets.yaml
sops decrypt systems/$HOST/secrets.yaml > /dev/null && echo OK
```

**5. Declare the recipient** in `systems/<host>/configuration.nix` (`myConfig.system.ageRecipient = "age1...";`, output of step 1) and add the host to `systems/hosts.nix`.

**Reinstalling an enrolled host** formats its disk, hence a new host key: generate it as above, redo steps 1 and 3 (replace the old key in `.sops.yaml` and `ageRecipient`) and run `sops updatekeys`.

## Managing secrets

Secrets live in `systems/<host>/secrets.yaml`. From the repository root on the admin PC:

```bash
nix shell nixpkgs#sops nixpkgs#mkpasswd
export SOPS_AGE_KEY_FILE=~/.config/sops/age/keys.txt
File=systems/server-1-m710q/secrets.yaml
```

| Task                                            | Command                                                            |
| ----------------------------------------------- | ------------------------------------------------------------------ |
| Add, change or remove a value (opens `$EDITOR`) | `sops edit $File`                                                  |
| Change the `bensuperpc` password                | `mkpasswd -m yescrypt`, then paste the hash with `sops edit $File` |
| Read one value                                  | `sops decrypt --extract '["api"]["token"]' $File`                  |
| After changing the recipients in `.sops.yaml`   | `sops updatekeys -y $File`                                         |

Do not use `sops set`: it once left this repository's secrets file with a wrong MAC and a missing key.
After any change, check that the **whole** file decrypts before deploying: `sops decrypt $File > /dev/null && echo OK`.

A new secret must also be declared in Nix, in the module that uses it:

```nix
sops.secrets."api/token" = { };                        # key ["api"]["token"] of the host file
# ... = config.sops.secrets."api/token".path;         # /run/secrets/api/token at runtime
```

`nix flake check` fails (check `sops-<host>`, no decryption) if a declared secret is missing from the host file, so removing a value also means removing its `sops.secrets` declaration.

**Rotating the admin key**: generate a new key, put its public key in place of `&admin_bensuperpc` in `.sops.yaml`, then:

```bash
for File in systems/*/secrets.yaml; do
  SOPS_AGE_KEY_FILE=/path/to/old/keys.txt sops updatekeys -y $File   # new recipients, same data key
  sops rotate -i $File                                              # new data key, with the new key
done
```

`updatekeys` alone keeps the data key, which the old key can still unwrap. If the old key leaked, also change the secret values: it decrypts them in every past revision of the file.

## Install the system

```bash
sudo nixos-install --flake .#server-1-m710q --root /mnt --no-root-passwd --show-trace
```

Reboot into the installed system, the next sections run on it.

## Secure Boot (Lanzaboote)

Skip this section if the host does not use `myConfig.system.secureboot.enable = true`, and do it **before** enrolling TPM2.

[Lanzaboote](https://github.com/nix-community/lanzaboote) replaces `systemd-boot` and signs the boot stub and kernel. The keys are enrolled in the firmware last, once everything on the ESP is signed:

1. Still on `systemd-boot`, create the keys with `sbctl` (installed by default, see [modules/common/boot.nix](../modules/common/boot.nix)). With impermanence, `/var/lib/sbctl` must be the bind mount from `/persist` (it is on every host): keys created outside of it are lost at the next reboot.

```bash
findmnt /var/lib/sbctl   # impermanence only: must list a mount
sudo sbctl create-keys
```

2. Set `myConfig.system.secureboot.enable = true;` in `systems/<host>/configuration.nix`.
3. Rebuild and switch (this signs the stub and kernels), then check (the kernel images under `/boot/EFI/nixos/` are expected to stay unsigned):

```bash
sudo nixos-rebuild switch --flake .#<host>
sudo sbctl verify
```

4. Reboot into the firmware setup and put Secure Boot into **Setup Mode** (clear the platform key).
5. Boot the system and enroll the keys:

```bash
sudo sbctl enroll-keys --microsoft
```

6. Reboot, enable Secure Boot enforcement in the firmware if it was not done, then verify:

```bash
sbctl status
bootctl status
```

`myConfig.system.secureboot.pkiBundle` must match where `sbctl` wrote the keys (`/var/lib/sbctl` by default).

## Enroll TPM2 for LUKS auto-unlock

Without Secure Boot:

```bash
sudo systemd-cryptenroll /dev/disk/by-partlabel/luks --tpm2-device=auto --tpm2-with-pin=yes
```

Without `--tpm2-with-pin=yes` it unlocks with no PIN: only on machines where physical theft is not a concern.

With Secure Boot:

```bash
sudo systemd-cryptenroll /dev/disk/by-partlabel/luks --tpm2-device=auto --tpm2-pcrs=0+1+2+7
```

PCR 0, 1 and 2 measure the firmware code, its settings and the option ROMs, PCR 7 the Secure Boot state. After a firmware update (`fwupdmgr` included), a BIOS setting change or a Secure Boot change (`sbctl enroll-keys` again, toggling it in firmware), auto-unlock stops working: boot falls back to the LUKS passphrase prompt (a headless host waits there) until you wipe and re-enroll:

```bash
sudo systemd-cryptenroll /dev/disk/by-partlabel/luks --wipe-slot=tpm2
sudo systemd-cryptenroll /dev/disk/by-partlabel/luks --tpm2-device=auto --tpm2-pcrs=0+1+2+7
```

## LUKS header backup

Recommended:

```bash
sudo cryptsetup luksHeaderBackup /dev/disk/by-partlabel/luks --header-backup-file luks-header-server-1-m710q.img
```

Restore **if needed**:

```bash
sudo cryptsetup luksHeaderRestore /dev/disk/by-partlabel/luks --header-backup-file luks-header-server-1-m710q.img
```
