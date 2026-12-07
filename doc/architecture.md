# Architecture

## How a host is built

```mermaid
flowchart LR
  inventory["systems/hosts.nix<br/>name, ip, channel"] --> flake["flake/hosts.nix"]
  flake --> modules["modules/<br/>every host"]
  flake --> host["systems/NAME/configuration.nix"]
  host --> hw["hardware-configuration.nix<br/>disko.nix"]
  host --> role["roles/*.nix"]
  host --> users["users/NAME/system.nix"]
  role --> apps["apps/*.nix"]
  host -. extras .-> apps
  users --> home["Home Manager<br/>users/NAME/home"]
  flake --> out["nixosConfigurations<br/>colmenaHive (hosts with an ip)"]
```

## Always-imported modules

```mermaid
mindmap
  root((modules))
    common
      boot · kernel · firmware
      network · secure DNS · SSH
      nixos settings · secrets · maintenance
      impermanence · snapper · TPM · Secure Boot
      audio · locales · user
    drivers
      GPU Intel · AMD · software
      Bluetooth
    gui
      desktop option
      KDE Plasma 6
      LXQt
      fonts · Flatpak
    microvm
```
