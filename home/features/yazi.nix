{pkgs, ...}: let
  key = on: run: desc: {inherit on run desc;};
in {
  programs.yazi = {
    enable = true;
    shellWrapperName = "y";
    enableZshIntegration = true;

    extraPackages = with pkgs; [
      git
      lazygit
      ouch
      glow
      duckdb
      exiftool
      mediainfo
      wl-clipboard
      mpv
      imv
      zathura
      xdg-utils
    ];

    plugins = with pkgs.yaziPlugins; {
      full-border = {
        package = full-border;
        setup = true;
      };
      git = {
        package = git;
        setup = true;
        settings.order = 1500;
      };
      githead = {
        package = githead;
        setup = true;
      };
      smart-enter = {
        package = smart-enter;
        setup = true;
        settings.open_multi = true;
      };
      relative-motions = {
        package = relative-motions;
        setup = false;
        settings = {
          show_numbers = "relative";
          show_motion = true;
          enter_mode = "first";
        };
      };
      duckdb = {
        package = duckdb;
        setup = true;
      };
      inherit
        smart-filter
        smart-paste
        jump-to-char
        toggle-pane
        chmod
        mount
        diff
        vcs-files
        lazygit
        ouch
        piper
        wl-clipboard
        ;
    };

    settings = {
      mgr = {
        ratio = [1 3 4];
        sort_by = "natural";
        sort_dir_first = true;
        linemode = "size";
        show_hidden = true;
        show_symlink = true;
        scrolloff = 255;
      };

      preview = {
        wrap = "yes";
        tab_size = 2;
        max_width = 1600;
        max_height = 1600;
        image_filter = "lanczos3";
        image_quality = 90;
      };

      tasks = {
        file_workers = 8;
        plugin_workers = 8;
        fetch_workers = 8;
        preload_workers = 4;
        process_workers = 8;
        image_alloc = 1073741824; # 1 GiB
      };

      opener = {
        edit = [
          {
            run = "$EDITOR %s";
            desc = "Editor";
            block = true;
            for = "unix";
          }
        ];
        play = [
          {
            run = "mpv --force-window %s";
            desc = "mpv";
            orphan = true;
            for = "unix";
          }
        ];
        image = [
          {
            run = "imv %s";
            desc = "imv";
            orphan = true;
            for = "unix";
          }
        ];
        pdf = [
          {
            run = "zathura %s1";
            desc = "Zathura";
            orphan = true;
            for = "unix";
          }
        ];
      };

      open.prepend_rules = [
        {
          mime = "image/*";
          use = ["image" "open" "reveal"];
        }
        {
          mime = "application/pdf";
          use = ["pdf" "open" "reveal"];
        }
      ];

      plugin = {
        prepend_fetchers = [
          {
            url = "*";
            run = "git";
            group = "git";
          }
          {
            url = "*/";
            run = "git";
            group = "git";
          }
        ];
        prepend_preloaders = [
          {
            url = "*.{csv,tsv,parquet}";
            run = "duckdb";
            multi = false;
          }
        ];
        prepend_previewers = [
          {
            url = "*.{csv,tsv,parquet}";
            run = "duckdb";
          }
          {
            url = "*.md";
            run = ''piper -- CLICOLOR_FORCE=1 glow -w=$w -s=dark "$1"'';
          }
          {
            mime = "application/{*zip,tar,bzip2,7z*,rar,xz,zstd,java-archive}";
            run = "ouch";
          }
        ];
      };
    };

    keymap.mgr.prepend_keymap =
      [
        # navigation
        (key "l" "plugin smart-enter" "Enter dir or open file")
        (key "<Right>" "plugin smart-enter" "Enter dir or open file")
        (key "p" "plugin smart-paste" "Paste into hovered dir or CWD")
        (key "f" "plugin jump-to-char" "Jump to char")
        (key "F" "plugin smart-filter" "Smart filter")

        # panes and tools
        (key "T" "plugin toggle-pane max-preview" "Maximize preview")
        (key ["<C-w>" "p"] "plugin toggle-pane min-preview" "Hide preview")
        (key "M" "plugin mount" "Mount manager")
        (key "C" "plugin ouch" "Compress with ouch")
        (key "<C-y>" "plugin wl-clipboard" "Copy files to Wayland clipboard")
        (key "!" ''shell "$SHELL" --block'' "Shell here")
        (key ["c" "m"] "plugin chmod" "Chmod")
        (key ["c" "i"] "plugin diff" "Diff selected with hovered")

        # git
        (key ["g" "i"] "plugin lazygit" "Lazygit")
        (key ["g" "v"] "plugin vcs-files" "Changed git files")
        (key ["g" "r"] ''shell -- ya emit cd "$(git rev-parse --show-toplevel)"'' "Repo root")

        (key ["<C-w>" "v"] "shell -- zellij edit --direction right %h" "Edit in right split")
        (key ["<C-w>" "s"] "shell -- zellij edit --direction down %h" "Edit in lower split")
        (key ["<C-w>" "f"] "shell -- zellij edit --floating %h" "Edit in floating pane")
        (key ["<C-w>" "t"] "shell -- zellij action new-pane --floating --cwd %d1" "Floating shell here")
      ]
      ++ map (n: key (toString n) "plugin relative-motions ${toString n}" "Relative motion")
      [1 2 3 4 5 6 7 8 9];
  };
}
