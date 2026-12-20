{ lib, pkgs, ... }:
{
  environment.systemPackages = [ pkgs.kdePackages.skanpage ];

  environment.persistence."/persist".directories = [ "/var/lib/cups" ];

  services.avahi = {
    enable = lib.mkDefault true;
    nssmdns4 = lib.mkDefault true;
    openFirewall = lib.mkDefault true;
  };

  hardware.sane = {
    enable = lib.mkDefault true;
    extraBackends = [ pkgs.sane-airscan ];
  };

  # Enable CUPS to print documents.
  services.printing = {
    enable = lib.mkDefault true;

    # listenAddresses = [ "*:631" ];
    # allowFrom = [ "all" ];
    # browsing = true;
    # defaultShared = true;
    # openFirewall = true;

    drivers = with pkgs; [
      gutenprint
      # Brother
      brlaser
      # Samsung
      splix
      # samsung-unified-linux-driver # Non-free
      # Epson
      epson-escpr2
      epson-escpr
      # Lexmark
      postscript-lexmark
      # HP
      hplip
      # hplipWithPlugin # Non-free
    ];
  };
}
