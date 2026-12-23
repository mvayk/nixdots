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
    enable = lib.mkEnableOption "CLI tooling";
    core.enable = mkSub cfg.enable "core CLI necessities";
    docs.enable = mkSub false "man pages and documentation tools";
    monitoring.enable = mkSub false "system and process monitoring tools";
    network.enable = mkSub false "network diagnostics tools";
    fun.enable = mkSub false "fun terminal toys";
  };

  config = lib.mkMerge [
    (lib.mkIf cfg.core.enable {
      programs = {
        zsh.enable = true;
        git.enable = true;
      };

      services.openssh = {
        enable = true;
        settings.X11Forwarding = true;
      };

      environment.systemPackages = with pkgs; [
        zsh-completions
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
        # starship # disabled in home manager; oh-my-posh is used
        # sops # sops-nix removed
        # age # only needed with sops
        gnupg
        socat
        openssh
        lazygit
        git-lfs
        just
        nix-search
        usbutils
      ];
    })

    (lib.mkIf cfg.docs.enable {
      environment.systemPackages = with pkgs; [
        more
        most
        tldr
        man-pages
        man-pages-posix
        glow
      ];
    })

    (lib.mkIf cfg.monitoring.enable {
      environment.systemPackages = with pkgs; [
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
        bottom
        lnav
        hyperfine
        wiremix
        nvtop
        systemctl-tui
      ];
    })

    (lib.mkIf cfg.network.enable {
      environment.systemPackages = with pkgs; [
        gping
        trippy
        bandwhich
        iftop
        nethogs
      ];
    })

    (lib.mkIf cfg.fun.enable {
      environment.systemPackages = with pkgs; [
        # trippy # moved to my.cli.network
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
