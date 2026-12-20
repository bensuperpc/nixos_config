{ ... }:
{
  imports = [
    ./ssh.nix
    ./memory.nix
    ./logs.nix
    ./disk-health.nix
  ];
}
