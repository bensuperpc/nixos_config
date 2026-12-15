{
  inputs,
  lib,
  ...
}:
let
  channels = {
    stable-2605 = {
      nixpkgs = inputs.nixpkgs-2605;
      homeManager = inputs.home-manager-2605;
    };
    stable-2611 = {
      nixpkgs = inputs.nixpkgs-2611;
      homeManager = inputs.home-manager-2611;
    };
    unstable = {
      nixpkgs = inputs.nixpkgs-unstable;
      homeManager = inputs.home-manager;
    };
  };

  pkgsCache = lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (
    system:
    lib.mapAttrs (
      _: channel:
      import channel.nixpkgs {
        inherit system;
        config.allowUnfreePredicate = import ../lib/unfree-predicate.nix lib;
      }
    ) channels
  );

  hosts = lib.mapAttrs (
    name: host:
    let
      unknown = removeAttrs host [
        "ip"
        "port"
        "deployUser"
        "channel"
        "buildOnTarget"
      ];
    in
    lib.throwIfNot (
      unknown == { }
    ) "systems/hosts.nix: unknown field(s) for ${name}: ${toString (lib.attrNames unknown)}" host
  ) (import ../systems/hosts.nix);
  deployableHosts = lib.filterAttrs (_: host: host ? ip) hosts;

  channelName = host: host.channel or "unstable";

  specialArgs = { inherit inputs; };

  hostModules = name: host: [
    ../systems/${name}/configuration.nix
    ../modules
    channels.${channelName host}.homeManager.nixosModules.home-manager
    inputs.impermanence.nixosModules.impermanence
    inputs.disko.nixosModules.disko
    inputs.sops-nix.nixosModules.sops
    inputs.lanzaboote.nixosModules.lanzaboote
    inputs.microvm.nixosModules.host
    inputs.nix-flatpak.nixosModules.nix-flatpak
    inputs.nix-index-database.nixosModules.nix-index
    (
      { config, ... }:
      {
        _module.args.pkgsSets = pkgsCache.${config.nixpkgs.hostPlatform.system};
      }
    )
    {
      networking.hostName = name;
      services.openssh.ports = [ (host.port or 22) ];
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        sharedModules = [
          inputs.plasma-manager.homeModules.plasma-manager
          inputs.nix-flatpak.homeManagerModules.nix-flatpak
          inputs.sops-nix.homeManagerModules.sops
        ];
      };
    }
  ];

  nixosSystemParity = nixpkgs: {
    nixpkgs.flake.source = nixpkgs.outPath;
    system.nixos = {
      versionSuffix = nixpkgs.lib.trivial.versionSuffix;
      revision = nixpkgs.lib.trivial.revisionWithDefault null;
    };
  };
in
{
  flake = {
    nixosConfigurations = lib.mapAttrs (
      name: host:
      channels.${channelName host}.nixpkgs.lib.nixosSystem {
        modules = hostModules name host;
        inherit specialArgs;
      }
    ) hosts;

    colmenaHive = inputs.colmena.lib.makeHive (
      {
        meta = {
          nixpkgs = pkgsCache.x86_64-linux.unstable;
          nodeNixpkgs = lib.mapAttrs (
            name: host:
            pkgsCache.${
              inputs.self.nixosConfigurations.${name}.config.nixpkgs.hostPlatform.system
            }.${channelName host}
          ) deployableHosts;
          inherit specialArgs;
        };
      }
      // lib.mapAttrs (name: host: {
        deployment = {
          targetHost = host.ip;
          targetUser = host.deployUser or "deploy";
          targetPort = host.port or 22;
          buildOnTarget = host.buildOnTarget or true;
          allowLocalDeployment = true;
        };
        imports = hostModules name host ++ [
          (nixosSystemParity channels.${channelName host}.nixpkgs)
        ];
      }) deployableHosts
    );
  };
  perSystem =
    { system, ... }:
    {
      _module.args.pkgsSets = pkgsCache.${system};
    };
}
