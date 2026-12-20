{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Text editors
    vim-full
    neovim
    helix
    pragtical

    # IDEs
    qtcreator
    kdePackages.kdevelop
  ];
}
