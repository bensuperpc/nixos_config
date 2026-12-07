{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    pragtical
    vscode
  ];

  home-manager.sharedModules = [
    (
      { lib, ... }:
      {
        programs.vscode.enable = lib.mkDefault true;
      }
    )
  ];
}
