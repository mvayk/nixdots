{lib, ...}: {
  programs.ghostty = {
    settings = {
      keybind = [
        "ctrl+backspace=text:\\x1b\\x7f"
        "ctrl+shift+c=copy_to_clipboard:plain"
      ];
      window-padding-color = "extend";
      confirm-close-surface = false;
      clipboard-write = "allow";
      shell-integration-features = lib.mkDefault ["ssh-env,ssh-terminfo"];
      theme = lib.mkDefault "Builtin Dark";
      shell-integration = ["zsh"];
      font-family = lib.mkDefault "SpaceMono Nerd Font Mono";
      #copy-on-select = "clipboard";
      #font-style = "Medium";
      #adjust-cell-height = "+20%";
      cursor-style = "block";
      #command = "${lib.getExe pkgs.zellij} attach --create main";
    };
  };
}
