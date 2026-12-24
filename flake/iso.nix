{ inputs, lib, ... }:
let
  commonModule =
    { pkgs, ... }:
    {
      imports = [ ../modules/common/locales.nix ];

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
        colmena
        gnumake
      ];
    };

  mkIso =
    profile:
    (inputs.nixpkgs.lib.nixosSystem {
      modules = [
        commonModule
        "${inputs.nixpkgs}/nixos/modules/installer/cd-dvd/${profile}.nix"
      ];
    }).config.system.build.isoImage;
in
{
  perSystem =
    { system, ... }:
    {
      packages = lib.optionalAttrs (system == "x86_64-linux") {
        iso = mkIso "installation-cd-minimal";
        iso-graphical = mkIso "installation-cd-graphical-calamares-plasma6";
        iso-new-kernel = mkIso "installation-cd-minimal-new-kernel";
      };
    };
}
