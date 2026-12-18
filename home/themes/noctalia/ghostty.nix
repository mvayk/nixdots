{
  config,
  lib,
  ...
}: let
  options = import ../../../modules/options.nix;
in {
  imports = [../../features/ghostty.nix];

  programs.ghostty = {
    settings = {
      window-decoration = false;
      font-size = 14;
      #custom-shader-animation = "always";
      #custom-shader = "${config.xdg.configHome}/ghostty/shaders/cursor_tail.glsl";
      background-opacity = options.opacity;
      cursor-style = "block";
      shell-integration-features = lib.mkForce ["ssh-env,ssh-terminfo,no-cursor"];
      window-padding-x = 15;
      #window-padding-y = 15;

      #background-opacity-cells = true;
      #font-family = "Mononoki Nerd Font Mono";
      #font-family = "JetBrainsMono Nerd Font Mono";
      #font-family = "Annotation Mono";
      font-family = "Agave Nerd Font Mono";
      #font-style = "Medium";
      #adjust-cell-height = "+20%";
      #cursor-style = "underline";
      #theme = "Oxocarbon";
      theme = lib.mkForce "noctalia";
    };
  };

  # xdg.configFile."ghostty/shaders/cursor_tail.glsl".source = ../../features/ghostty/cursor_tail.glsl;
}
