{pkgs, ...}: {
  imports = [./${theme}.nix ../../features/ghostty.nix];
}
