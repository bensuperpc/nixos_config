{ inputs, lib, ... }:
{
  perSystem =
    { pkgs, system, ... }:
    lib.mkIf (system == "x86_64-linux") {
      checks.vm-ssh = pkgs.testers.runNixOSTest {
        name = "vm-ssh";

        nodes.machine = {
          imports = [
            inputs.impermanence.nixosModules.impermanence
            ../modules/common/services/ssh.nix
          ];

          environment.persistence."/persist".enableWarnings = false;
        };

        testScript = ''
          machine.wait_for_unit("sshd.service")
          machine.wait_for_unit("fail2ban.service")
          machine.succeed("/run/current-system/sw/bin/sshd -T -f /etc/ssh/sshd_config | grep -qix 'passwordauthentication no'")
          machine.succeed("/run/current-system/sw/bin/sshd -T -f /etc/ssh/sshd_config | grep -qix 'permitrootlogin no'")
        '';
      };
    };
}
