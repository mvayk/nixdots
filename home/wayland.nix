{pkgs, ...}: {
  imports = [./features/ghostty.nix ./features/swayimg.nix ./features/starship.nix];
  home.packages = [pkgs.ghostty];
  programs.ghostty.enable = true;
  programs.starship.enable = false;
  programs.swayimg.enable = true;
}
