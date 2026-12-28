{
  pkgs,
  inputs,
  lib,
  ...
}: {
  imports = [../wayland.nix];

  services.displayManager.defaultSession = "plasma";
  services.desktopManager.plasma6.enable = true;

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    kwallet
    kwallet-pam
    kwalletmanager
  ];

  xdg.portal.enable = true;

  environment.systemPackages = with pkgs; [
    darkly
    kde-rounded-corners
    # kdePackages.qtstyleplugin-kvantum
    # nwg-look
    papirus-icon-theme
    nerd-fonts.dejavu-sans-mono
  ];
}
