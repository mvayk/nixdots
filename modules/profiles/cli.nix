{
  pkgs,
  lib,
  config,
  mkSub,
  ...
}: let
  cfg = config.my.cli;
in {
  options.my.cli = {
    enable = lib.mkEnableOption "all cli stuff";
    main.enable = mkSub cfg.enable "cli tools";
    fun.enable = mkSub cfg.enable "cli fun";
  };

  config = lib.mkMerge [
    (lib.mkIf cfg.main.enable {
      programs = {
        zsh.enable = true;
        git.enable = true;
      };

      services.openssh = {
        enable = true;
        settings.X11Forwarding = true;
      };

      environment.systemPackages = with pkgs; [
        curl
        wget
        file
        tree
        bat
        lsd
        ripgrep
        fd
        fzf
        jq
        delta
        ouch-rar # replaces zip/unzip/unar/p7zip/rar
        tmux
        atuin
        pay-respects
        zoxide
        starship
        more
        most
        tldr
        man-pages
        man-pages-posix
        sops
        age
        gnupg
        socat
        openssh
        gping
        trippy
        bandwhich
        lazygit
        git-lfs
        just
        hyperfine
        nix-search
        btop
        procs
        fastfetch
        watch
        viddy
        ttyplot
        dooit
        kmon
        hexyl
        s-tui
        sampler
        glances
        iftop
        nethogs
        bottom
        lnav
        usbutils
        wiremix
        nvtop
        systemctl-tui
        glow
      ];
    })

    (lib.mkIf cfg.fun.enable {
      environment.systemPackages = with pkgs; [
        trippy
        genact
        # hollywood | broken
        binocle
        confetty
        cmatrix
        neo
        tmatrix
        terminaltexteffects
        chafa
        tplay
        durdraw
        astroterm
        globe-cli
        tenki
        weathr
        ternimal
        lavat
        cava
        tty-clock
        termdown
        ttyper
        onefetch
        nms
        macchina
      ];
    })
  ];
}
