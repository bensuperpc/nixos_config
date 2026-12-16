{
  environment.persistence."/persist".directories = [ "/var/lib/flatpak" ];

  services.flatpak = {
    enable = true;
    update.onActivation = true;
  };
}
