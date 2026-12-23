{...}: {
  imports = [./features/ghostty.nix ./features/swayimg.nix ./features/starship.nix];
  # ghostty package is installed globally in modules/wayland.nix
  programs.ghostty.enable = true;
  programs.starship.enable = false;
  programs.swayimg.enable = true;
}
