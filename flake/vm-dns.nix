{ inputs, lib, ... }:
{
  perSystem =
    { pkgs, system, ... }:
    lib.mkIf (system == "x86_64-linux") {
      checks.vm-dns = pkgs.testers.runNixOSTest {
        name = "vm-dns";

        nodes.machine = {
          imports = [
            inputs.impermanence.nixosModules.impermanence
            ../modules/common/network/secure-dns.nix
          ];

          environment.persistence."/persist".enableWarnings = false;
          environment.systemPackages = [ pkgs.dig ];
        };

        # No Internet in the VM: only the local record can be resolved.
        testScript = ''
          machine.wait_for_unit("unbound.service")
          machine.wait_for_unit("dnscrypt-proxy.service")
          machine.wait_for_open_port(53)
          machine.succeed("dig +short mabox @127.0.0.1 | grep -qx 192.168.1.1")
        '';
      };
    };
}
