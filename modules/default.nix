{
  ...
}:
{
  imports = [
    ./common
    ./drivers
    ./gui
    ./microvm
  ];

  config = {
    nixpkgs.hostPlatform = "x86_64-linux";

    # Allow unfree packages
    nixpkgs.config.allowUnfree = true;
  };
}
