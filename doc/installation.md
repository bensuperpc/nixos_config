# Installation

Hosts are installed from the admin PC with [nixos-anywhere](https://github.com/nix-community/nixos-anywhere), the target only boots the NixOS live USB. The commands use `server-1-m710q`, replace it with your host name.

A host is a `systems/<host>/` folder with three `.nix` files, plus `secrets.yaml`. `hardware-configuration.nix` is generated during the install, you write the other two.

`disko.nix`:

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
    ../../roles/system/family.nix
    ../../users/bensuperpc
  ];

  home-manager.users.bensuperpc.imports = [ ../../roles/home/desktop.nix ];

  myConfig = {
    drivers.gpu.intel = {
      enable = true;
      generation = "skylake";
    };
    system = {
      tpm.enable = true;
      impermanence.enable = true;
      deploy.authorizedKeys = [ "ssh-ed25519 AAAA..." ];
    };
  };

  system.stateVersion = "26.11";
}
```

## Live ISO

The official NixOS live USB works, `flake/iso.nix` builds one that also has the `sshPubKeyAccess` key for `root`, the French keyboard, flakes, `git` and `disko`:

```bash
nix build .#iso                              # result/iso/*.iso
nix build .#iso-graphical                    # or: same with GUI
lsblk                                        # find the USB stick
sudo cp result/iso/*.iso /dev/sdX && sync    # erases /dev/sdX
```

With ISO, skip `passwd root`, in [Run the install](#run-the-install), drop the `read -rs SSHPASS` line and replace `--env-password` with `-i ~/.ssh/id_ed25519_bensuperpc_2027`.

To repair an installed host, mount its disk (it asks for the LUKS passphrase and formats nothing), then enter the system. This needs the network:

```bash
sudo disko --mode mount --flake github:bensuperpc/nixos_config#<host>
sudo nixos-enter
```

## Install with nixos-anywhere

A wired network is easier than Wi-Fi. Any other Linux with root SSH also works instead of the live USB.

### Prepare the target

Set a root password, note the IP and find the target disk:

```bash
sudo passwd root
ip -brief address
ls -l /dev/disk/by-id/
```

Put that disk in `device`, in `systems/<host>/disko.nix`.

### Generate the host key

On the admin PC, from the repository root. sops-nix decrypts the secrets with this key, keep it **outside the repository**.

```bash
nix shell nixpkgs#sops nixpkgs#ssh-to-age nixpkgs#mkpasswd
export SOPS_AGE_KEY_FILE=~/.config/sops/age/keys.txt
HOST=server-1-m710q
IP=192.168.1.26
EXTRA=$(mktemp -d)
install -d -m 755 $EXTRA/persist/etc/ssh   # $EXTRA/etc/ssh without impermanence
ssh-keygen -t ed25519 -N "" -f $EXTRA/persist/etc/ssh/ssh_host_ed25519_key
ssh-to-age -i $EXTRA/persist/etc/ssh/ssh_host_ed25519_key.pub
# age1...
```

### Enroll the host in sops-nix

**1. `.sops.yaml`**: add the recipient and a rule (**replace** the old key if the host is already listed).

```yaml
keys:
  - &admin_bensuperpc age1...
  - &server_1_m710q age1... # <- the host recipient

creation_rules:
  - path_regex: systems/server-1-m710q/secrets\.yaml$
    key_groups:
      - age:
          - *admin_bensuperpc
          - *server_1_m710q
```

**2. `systems/$HOST/secrets.yaml`**, with one `<user>.password` entry per user the host imports:

```bash
# New file: print the password hash, then paste it in the editor as
#   bensuperpc:
#     password: "<hash>"
mkpasswd -m yescrypt
sops edit systems/$HOST/secrets.yaml

# Existing file (reinstall, host key change): re-encrypt for the new recipient
sops updatekeys -y systems/$HOST/secrets.yaml
```

Check the recipient, and that the admin key decrypts:

```bash
grep 'recipient:' systems/$HOST/secrets.yaml
sops decrypt systems/$HOST/secrets.yaml > /dev/null && echo OK
```

**3. Nix**: set `myConfig.system.ageRecipient = "age1...";` in `systems/<host>/configuration.nix` and add the host to `systems/hosts.nix`.

`git add` every new or changed file: flakes only see tracked files.

**Already installed host** (e.g. key rotation): read the recipient over the network, after checking that both fingerprints match, then do steps 1 to 3.

```bash
ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub          # on the target
ssh-keyscan -t ed25519 $IP 2>/dev/null | ssh-keygen -lf -  # on the PC
ssh-keyscan -t ed25519 $IP 2>/dev/null | ssh-to-age
```

### Run the install

**This formats the entire target disk.** Use an interactive terminal: disko asks for the LUKS passphrase twice.

```bash
read -rs SSHPASS && export SSHPASS   # the root password of the live USB
nix run --inputs-from . nixpkgs#nixos-anywhere -- \
  --env-password \
  --flake .#$HOST \
  --target-host root@$IP \
  --extra-files $EXTRA \
  --generate-hardware-config nixos-generate-config systems/$HOST/hardware-configuration.nix
```

It generates `hardware-configuration.nix`, builds on the admin PC, formats the disk, installs the system with the host key and reboots.

### First boot

Remove the live USB and type the LUKS passphrase at the console (unlocking takes about 15 s).

### Connect from the admin PC

If you used SSH on the live USB, drop its host key first.

```bash
ssh-keygen -R $IP
ssh-keygen -lf $EXTRA/persist/etc/ssh/ssh_host_ed25519_key.pub   # must match what ssh shows
```

ssh and Colmena need the private key matching `sshPubKeyAccess` ([variables.nix](../users/bensuperpc/variables.nix)), set it in `~/.ssh/config`:

```text
Host <ip>
  User bensuperpc
  IdentityFile ~/.ssh/id_ed25519_bensuperpc_2027
```

Then [enroll the TPM](#enroll-tpm2-for-luks-auto-unlock) if wanted.

### Clean up

Delete the host key:

```bash
rm -rf $EXTRA
```

Rewrite the generated `systems/$HOST/hardware-configuration.nix` like the other hosts', or the CI lint fails (`nix fmt`, no unused `pkgs` argument, a single `boot = { ... }` block). Then commit.

**Reinstall**: same procedure, the new host recipient replaces the old one in `.sops.yaml` and `ageRecipient`.

## Managing secrets

On the admin PC, from the repository root. `keys.txt` holds the admin key, derived from `id_ed25519_bensuperpc_2027` ([README](../README.md#prerequisites)).

```bash
nix shell nixpkgs#sops nixpkgs#mkpasswd
export SOPS_AGE_KEY_FILE=~/.config/sops/age/keys.txt
File=systems/server-1-m710q/secrets.yaml
```

A host can also decrypt its own file, so to edit it there, load its SSH key instead of `keys.txt` (`/etc/ssh/` without impermanence):

```bash
export SOPS_AGE_KEY=$(sudo cat /persist/etc/ssh/ssh_host_ed25519_key | nix run nixpkgs#ssh-to-age -- -private-key)
```

| Task                                            | Command                                                            |
| ----------------------------------------------- | ------------------------------------------------------------------ |
| Add, change or remove a value (opens `$EDITOR`) | `sops edit $File`                                                  |
| Change the `bensuperpc` password                | `mkpasswd -m yescrypt`, then paste the hash with `sops edit $File` |
| Read one value                                  | `sops decrypt --extract '["api"]["token"]' $File`                  |
| After changing the recipients in `.sops.yaml`   | `sops updatekeys -y $File`                                         |

**Never use `sops set`**: it once broke this repository's secrets file (wrong MAC, missing key).

Before deploying, check that the **whole** file decrypts: `sops decrypt $File > /dev/null && echo OK`.

Declare a new secret in Nix too, `nix flake check` fails if a declared secret is missing from the host file.

```nix
sops.secrets."api/token" = { };                        # key ["api"]["token"] of the host file
# ... = config.sops.secrets."api/token".path;          # /run/secrets/api/token at runtime
```

**Rotating the admin key**: put the new public key in place of `&admin_bensuperpc` in `.sops.yaml`, then:

```bash
for File in systems/*/secrets.yaml; do
  SOPS_AGE_KEY_FILE=/path/to/old/keys.txt sops updatekeys -y $File   # new recipients, same data key
  sops rotate -i $File                                              # new data key, with the new key
done
```

If the old key leaked, also change the secret values: it still decrypts the git history.

## Secure Boot (Lanzaboote)

Only for `myConfig.system.secureboot.enable = true`. Do it **before** enrolling TPM2.

1. Still on `systemd-boot`, create the keys. With impermanence, `/var/lib/sbctl` must be mounted from `/persist`, or they are lost at reboot.

```bash
findmnt /var/lib/sbctl   # impermanence only: must list a mount
sudo sbctl create-keys
```

2. Set `myConfig.system.secureboot.enable = true;` in `systems/<host>/configuration.nix`.
3. Rebuild and check (the kernel images under `/boot/EFI/nixos/` stay unsigned):

```bash
sudo nixos-rebuild switch --flake .#<host>
sudo sbctl verify
```

4. In the firmware, put Secure Boot into **Setup Mode** (clear the platform key).
5. Boot and enroll the keys:

```bash
sudo sbctl enroll-keys --microsoft
```

6. Reboot, enable Secure Boot in the firmware if needed, then verify:

```bash
sbctl status
bootctl status
```

Lanzaboote signs with the keys in `/var/lib/sbctl`, the `sbctl` default path.

## Enroll TPM2 for LUKS auto-unlock

On the installed system, without the live USB. The LUKS passphrase stays as fallback.

**Enroll on the second boot, not the first**, then reboot to check that it unlocks alone.

With a PIN, without Secure Boot, it binds no PCR, so it does not check the boot state:

```bash
sudo systemd-cryptenroll /dev/disk/by-partlabel/luks --tpm2-device=auto --tpm2-with-pin=yes
```

Without PIN (unattended boot, only if physical theft is not a concern), and with Secure Boot:

```bash
sudo systemd-cryptenroll /dev/disk/by-partlabel/luks --tpm2-device=auto --tpm2-pcrs=0+1+2+7
```

With `--tpm2-pcrs=0+1+2+7`, a firmware update (`fwupdmgr` included), a BIOS setting or a Secure Boot change breaks the auto-unlock: the boot asks for the passphrase, and a headless host waits there. Re-enroll:

```bash
sudo systemd-cryptenroll /dev/disk/by-partlabel/luks --wipe-slot=tpm2
sudo systemd-cryptenroll /dev/disk/by-partlabel/luks --tpm2-device=auto --tpm2-pcrs=0+1+2+7
```

## USB stick for LUKS auto-unlock

Prepare the stick, with the right partition instead of `/dev/sdX1`:

```bash
lsblk -o NAME,SIZE,MODEL,LABEL
sudo mkfs.vfat -n UNLOCK /dev/sdX1   # erases the partition
```

Then on each host, after a [backup of the LUKS header](#luks-header-backup):

```bash
KEY=/mnt/$(hostname).key
sudo mount /dev/disk/by-label/UNLOCK /mnt
sudo dd if=/dev/urandom of=$KEY bs=512 count=8
sudo cryptsetup luksAddKey --key-slot 1 /dev/disk/by-partlabel/luks $KEY   # fails if slot 1 is used
sudo cryptsetup config /dev/disk/by-partlabel/luks --key-slot 1 --priority prefer
sudo cryptsetup open --test-passphrase --key-file $KEY -v /dev/disk/by-partlabel/luks
sudo umount /mnt
```

To remove the USB key from the LUKS configuration, use:

```bash
sudo cryptsetup luksKillSlot /dev/disk/by-partlabel/luks 1
```

## LUKS header backup

A damaged LUKS header makes the disk unreadable, even with the right passphrase. Back it up and keep the file on another disk:

```bash
sudo cryptsetup luksHeaderBackup /dev/disk/by-partlabel/luks --header-backup-file luks-header-server-1-m710q.img
```

To restore it:

```bash
sudo cryptsetup luksHeaderRestore /dev/disk/by-partlabel/luks --header-backup-file luks-header-server-1-m710q.img
```

## Change the LUKS passphrase

On the host:

```bash
sudo cryptsetup luksChangeKey --pbkdf argon2id --iter-time 15000 /dev/disk/by-partlabel/luks
sudo cryptsetup open --test-passphrase --disable-external-tokens -v /dev/disk/by-partlabel/luks # test the new passphrase
```

### Edit secrets with SOPS

Load the key, on the admin PC:

```bash
export SOPS_AGE_KEY=$(nix run nixpkgs#ssh-to-age -- -private-key -i ~/.ssh/id_ed25519_bensuperpc_2027)
```

Or on the host:

```bash
export SOPS_AGE_KEY=$(sudo cat /persist/etc/ssh/ssh_host_ed25519_key | nix run nixpkgs#ssh-to-age -- -private-key)
```

Then paste the new hash:

```bash
nix run nixpkgs#mkpasswd -- -m yescrypt
nix run nixpkgs#sops -- edit systems/server-1-m710q/secrets.yaml
nix run nixpkgs#sops -- decrypt systems/server-1-m710q/secrets.yaml > /dev/null && echo OK
unset SOPS_AGE_KEY
```

### Push configuration and reboot

From the admin PC:

```bash
make server-1-m710q.push
```

```bash
sudo nixos-rebuild switch --flake .#server-1-m710q
sudo reboot now
```
