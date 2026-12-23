{
  lib,
  pkgs,
  osConfig,
  ...
}: {
  imports = [
    ./btop.nix
    ./fastfetch.nix
    ./fish.nix
    ./ghostty.nix
    ./kitty.nix
    ./starship.nix
    ./swayimg.nix
    ./tmux.nix
    ./zellij.nix
    ./yazi.nix
    ./zsh.nix
    ./oh-my-posh.nix
  ];

  config = lib.mkIf osConfig.my.dev.java.enable {
    home.file = {
      ".local/share/jdks/openjdk25".source = "${pkgs.openjdk25}/lib/openjdk";
      ".local/share/jdks/openjdk21".source = "${pkgs.openjdk21}/lib/openjdk";
      ".local/share/jdks/openjdk17".source = "${pkgs.openjdk17}/lib/openjdk";
    };
  };
}
