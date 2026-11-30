{pkgs, ...}: {
  programs.yazi = {
    enable = true;

    enableZshIntegration = true;
    shellWrapperName = "y";

    settings = {
      mgr = {
        ratio = [1 4 3];
        sort_by = "natural";
        sort_dir_first = true;
        show_hidden = true;
        show_symlink = true;
      };
    };

    keymap = {
      mgr.prepend_keymap = [
        {
          on = "l";
          run = "plugin smart-enter";
          desc = "Enter directory, or open file";
        }
        {
          on = "<Esc>";
          run = "escape";
          desc = "Exit visual mode, clear selection, or cancel search";
        }
        {
          on = ["c" "m"];
          run = "plugin chmod";
          desc = "chmod selected files";
        }
      ];
    };

    plugins = {
      smart-enter = pkgs.yaziPlugins.smart-enter;
      chmod = pkgs.yaziPlugins.chmod;
    };
  };

  home.packages = with pkgs; [
    ffmpeg
    p7zip
    jq
    poppler-utils
    fd
    ripgrep
    fzf
    zoxide
    imagemagick
  ];
}
