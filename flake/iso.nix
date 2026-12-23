{ inputs, lib, ... }:
let
  isoModule =
    { modulesPath, pkgs, ... }:
    {
      imports = [
        "${modulesPath}/installer/cd-dvd/installation-cd-minimal.nix"
        ../modules/common/locales.nix
      ];

      nixpkgs.hostPlatform = "x86_64-linux";

      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];

      users.users.root.openssh.authorizedKeys.keys =
        (import ../users/bensuperpc/variables.nix).sshPubKeyAccess;

      environment.systemPackages = with pkgs; [
        disko
        git
        curl
        wget
      ];
    };
in
{
  perSystem =
    { system, ... }:
    {
      packages = lib.optionalAttrs (system == "x86_64-linux") {
        iso = (inputs.nixpkgs.lib.nixosSystem { modules = [ isoModule ]; }).config.system.build.isoImage;
      };
    };
}
