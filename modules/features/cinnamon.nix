{...}: {
  services.displayManager.defaultSession = "cinnamon";
  services.desktopManager.cinnamon.enable = true;
  xdg.portal.enable = true;

  imports = [../xorg.nix];
}
