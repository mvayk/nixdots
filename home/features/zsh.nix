{pkgs, ...}: {
  home.packages = with pkgs; [
    zsh-completions
    bat
    lsd
    fd
  ];

  home.sessionPath = [
    "$HOME/.local/bin"
    #    "$HOME/.cargo/bin"
    #    "$HOME/.spicetify"
  ];

  programs.fzf = {
    enable = true;
    defaultCommand = "fd --type f --hidden --exclude .git";
    defaultOptions = [
      "--bind ctrl-j:down,ctrl-k:up,ctrl-h:backward-char,ctrl-l:forward-char"
    ];
    fileWidget.options = [
      "--walker-skip .git,node_modules"
      "--preview 'bat --color=always --line-range :200 {}'"
    ];
    changeDirWidget.options = [
      "--walker-skip .git,node_modules"
      "--preview 'lsd --tree --depth 2 --color=always {}'"
    ];
    historyWidget.command = "";
  };

  programs.atuin = {
    enable = true;
    flags = ["--disable-up-arrow"];
  };

  programs.pay-respects.enable = true;

  programs.zoxide.enable = true;

  programs.zsh = {
    enable = true;
    autosuggestion.enable = false;
    syntaxHighlighting.enable = true;
    enableCompletion = true;
    autocd = true;

    history = {
      size = 50000;
      save = 50000;
      ignoreAllDups = true;
      share = true;
    };

    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"
        "sudo"
        "extract"
        "colored-man-pages"
        "copypath"
        "history-substring-search"
      ];
    };

    plugins = [
      {
        name = "fzf-tab";
        src = "${pkgs.zsh-fzf-tab}/share/fzf-tab";
      }
    ];

    shellAliases = {
      vim = "nvim";
      clear = "clear && mtodo list";
      cat = "bat --paging=never";

      ls = "lsd";
      ll = "lsd -l";
      la = "lsd -a";
      lla = "lsd -la";
      lt = "lsd --tree --depth 2";
      tree = "lsd --tree";

      zj = "zellij -l welcome";
      zij = "zellij";

      sue = "sudo -E nvim";
      ghidra = "_JAVA_AWT_WM_NONREPARENTING=1 ghidra";
      osu = "OSU_SDL3=1 osu!";
      nix-clean = "sudo nix-collect-garbage -d";
      ns = "niri msg action spawn --";
    };

    envExtra = ''
      export NIX_LD="$(cat ${pkgs.stdenv.cc}/nix-support/dynamic-linker)"
    '';

    initContent = ''
      if [[ -n $ZELLIJ ]]; then
        autoload -Uz add-zsh-hook
        _zj_preexec() { command zellij action rename-tab "''${1%% *}" &>/dev/null }
        _zj_precmd()  { command zellij action rename-tab "''${PWD:t}" &>/dev/null }
        add-zsh-hook preexec _zj_preexec
        add-zsh-hook precmd _zj_precmd
      fi

      function y() {
        local tmp="$(mktemp -t yazi-cwd.XXXXXX)" cwd
        yazi "$@" --cwd-file="$tmp"
        cwd="$(<"$tmp")"
        [[ -n "$cwd" && "$cwd" != "$PWD" ]] && builtin cd -- "$cwd"
        rm -f -- "$tmp"
      }

      mkcd() { mkdir -p "$1" && cd "$1" }
      edit() { neovide "$@" &! }

      bindkey "$terminfo[kcuu1]" history-substring-search-up
      bindkey "$terminfo[kcud1]" history-substring-search-down

      bindkey -r '^T'
      bindkey '^F' fzf-file-widget

      zstyle ':completion:*' menu no
      zstyle ':fzf-tab:*' fzf-bindings 'ctrl-j:down' 'ctrl-k:up'
      zstyle ':fzf-tab:complete:cd:*' fzf-preview 'lsd -1 --color=always $realpath'

      eval "$(oh-my-posh init zsh --config ~/.config/oh-my-posh/config.json)"

      mtodo list
    '';
  };
}
