# Dev tools, SSH keys, Syncthing: imported by ../system.nix on every host except the Raspberry Pi.
{
  imports = [
    ./home.nix
    ./programs
    # ../../apps/atuin.nix
    ../../apps/dev-base.nix
    ../../apps/dev-cpp.nix
    ../../apps/pandoc.nix
    ../../apps/syncthing.nix
  ];
}
