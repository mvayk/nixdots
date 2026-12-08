{pkgs, ...}: {
  programs.ghostty = {
    settings = {
      keybind = [
        "ctrl+backspace=text:\\x1b\\x7f"
        "ctrl+shift+c=copy_to_clipboard:plain"
      ];
      window-padding-color = "extend";
      confirm-close-surface = false;
      #copy-on-select = "clipboard";
      clipboard-write = "allow";
      shell-integration-features = ["ssh-env,ssh-terminfo"];
      shell-integration = ["zsh"];
      theme = "Dream Onward";
      #font-family = "Maple Mono NF";
      font-family = "Annotation Mono";
      #font-style = "Medium";
      #adjust-cell-height = "+20%";
      cursor-style = "block";
    };
  };
}
