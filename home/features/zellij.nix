{
  inputs,
  zjstatus,
  pkgs,
  ...
}: let
  zjstatusPane = ''
    pane size=1 borderless=true {
        plugin location="file:${zjstatus.packages.${pkgs.stdenv.hostPlatform.system}.default}/bin/zjstatus.wasm" {

            format_space "#[bg=default,fg=8]"
            format_left  "#[bg=default,fg=4,bold] {session}#[fg=8]: {tabs}"
            format_right "#[bg=default,fg=12,bold]{mode}{command_git_branch}#[fg=8]│#[fg=7] {datetime}"

            tab_normal         "#[fg=8] {index} {name} {sync_indicator}{fullscreen_indicator}{floating_indicator}"
            tab_active         "#[fg=12,bold]#[fg=7,bold]{index} {name} {sync_indicator}{fullscreen_indicator}{floating_indicator}#[fg=12,bold]"
            tab_separator      ""

            tab_sync_indicator       " "
            tab_fullscreen_indicator "□ "
            tab_floating_indicator   "󰉈 "
            mode_normal  "#[fg=10,bold] {name} "
            mode_locked  "#[fg=13,bold] {name} "
            mode_resize  "#[fg=3,bold] {name} "
            mode_pane    "#[fg=4,bold] {name} "
            mode_tab     "#[fg=5,bold] {name} "
            mode_scroll  "#[fg=6,bold] {name} "
            mode_session "#[fg=9,bold] {name} "
            mode_default_to_mode "normal"

            command_git_branch_command    "git branch --show-current"
            command_git_branch_format     "#[fg=3] {stdout} "
            command_git_branch_interval   "5"
            command_git_branch_rendermode "static"

            datetime        "{format}"
            datetime_format "%H:%M %d %b"
        }
    }
  '';

  pwn = pkgs.writeShellApplication {
    name = "pwn";
    runtimeInputs = [
      pkgs.zellij
      pkgs.coreutils
      pkgs.procps
      inputs.pwndbg.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
    text = ''
      # usage: pwn <pid|process-name>
      TARGET=''${1:?usage: pwn <pid|process-name>}
      GDB=''${GDB:-pwndbg}

      if [[ "$TARGET" =~ ^[0-9]+$ ]]; then
        PID=$TARGET
      else
        PID=$(pgrep -n -x "$TARGET") || { echo "no process named $TARGET" >&2; exit 1; }
      fi
      echo "attaching to $PID"

      D=$(mktemp -d /tmp/pwndbg.XXXXXX)
      trap 'rm -rf "$D"' EXIT

      printf '%s\n' \
        "$GDB -q -x $(printf %q "$D/init.gdb") -p $(printf %q "$PID")" \
        "touch $(printf %q "$D/done")" > "$D/gdb.sh"
      chmod +x "$D/gdb.sh"

      cat > "$D/init.gdb" <<EOF
      set context-sections "regs disasm stack backtrace"
      python
      import os, time
      d = "$D"
      for s in ("regs", "disasm", "stack", "backtrace"):
          p = os.path.join(d, s)
          while not (os.path.exists(p) and os.path.getsize(p)):
              time.sleep(0.05)
          tty = open(p).read().strip()
          gdb.execute(f"contextoutput {s} {tty} True")
      end
      context
      EOF

      cat > "$D/tab.kdl" <<EOF
      tab name="pwn" focus=true {
          pane split_direction="vertical" {
              pane name="gdb" size="45%" focus=true command="$D/gdb.sh"
              pane split_direction="horizontal" {
                  pane name="disasm" size="40%" command="sh" {
                      args "-c" "tty > $D/disasm; exec sleep infinity"
                  }
                  pane split_direction="vertical" size="45%" {
                      pane name="regs" command="sh" {
                          args "-c" "tty > $D/regs; exec sleep infinity"
                      }
                      pane name="stack" command="sh" {
                          args "-c" "tty > $D/stack; exec sleep infinity"
                      }
                  }
                  pane name="backtrace" size="15%" command="sh" {
                      args "-c" "tty > $D/backtrace; exec sleep infinity"
                  }
              }
          }
      ${zjstatusPane}
      }
      EOF

      if [[ -n "''${ZELLIJ:-}" ]]; then
        # already inside zellij: open as a new tab in the current session
        { echo "layout {"; cat "$D/tab.kdl"; echo "}"; } > "$D/layout.kdl"
        zellij action new-tab --layout "$D/layout.kdl"
        # keep $D alive until gdb exits (trap cleans up afterwards)
        until [[ -e "$D/done" ]]; do sleep 0.5; done
      else
        {
          echo "layout {"
          echo "    new_tab_template {"
          echo "        pane"
          echo '${zjstatusPane}'
          echo "    }"
          echo
          cat "$D/tab.kdl"
          echo "}"
        } > "$D/layout.kdl"
        zellij --session "pwn-$$" --new-session-with-layout "$D/layout.kdl"
      fi
    '';
  };
in {
  programs.zellij = {
    enable = true;

    settings = {
      show_startup_tips = false;
      session_serialization = false;
      mouse_mode = true;

      theme = "noctalia";
    };

    enableZshIntegration = false;
    #attachExistingSession = true;

    extraConfig = ''
            pane_frames false
            pane_frame_style "full"
            load_plugins {
                "https://github.com/dj95/zjstatus/releases/latest/download/zjframes.wasm" {
                  pane_frame_style "full"
                  hide_frame_for_single_pane "true"
                }
            }
            pane_frame_style "full"

      keybinds preset="default" {
          normal {
              unbind "Ctrl p" "Ctrl n" "Ctrl o" "Ctrl t" "Ctrl s" "Ctrl h" "Ctrl b" "Ctrl g" "Ctrl q"
          }
          locked {
              unbind "Ctrl g"
              bind "Alt g" { SwitchToMode "Normal"; }
              bind "Alt n" { GoToNextTab; }
          }
          shared_except "locked" {
              bind "Alt g" { SwitchToMode "Locked"; }
              bind "Alt w" { SwitchToMode "Pane"; }
              bind "Alt r" { SwitchToMode "Resize"; }
              bind "Alt t" { SwitchToMode "Tab"; }
              bind "Alt u" { SwitchToMode "Scroll"; }
              bind "Alt m" { SwitchToMode "Move"; }
              bind "Alt a" { SwitchToMode "Session"; }
              bind "Alt q" { Quit; }
              bind "Alt n" { GoToNextTab; }
              bind "Alt p" { GoToPreviousTab; }
              bind "Alt x" { CloseFocus; }
              bind "Alt s" { NewPane "Down"; }
              bind "Alt v" { NewPane "Right"; }
          }
      }

    '';
  };

  # keybinds {
  #     unbind "Ctrl b"
  #
  #     shared_except "tmux" "locked" {
  #         bind "Ctrl e" { SwitchToMode "Tmux"; }
  #     }
  #
  #     tmux {
  #         bind "Ctrl e" { Write 5; SwitchToMode "Normal"; }
  #         bind "|" { NewPane "Right"; SwitchToMode "Normal"; }
  #         bind "-" { NewPane "Down"; SwitchToMode "Normal"; }
  #     }
  # }

  xdg.configFile."zellij/layouts/default.kdl".text = ''
    layout {
      pane
      ${zjstatusPane}
    }
  '';

  xdg.configFile."zellij/layouts/monitor.kdl".text = ''
    session_name "monitor"
    attach_to_session true

    layout {
      default_tab_template {
        children
      }

      tab name="system" focus=true {
        pane split_direction="horizontal" {
          pane size="65%" split_direction="vertical" {
            pane size="60%" command="btm"
            pane split_direction="horizontal" {
              pane size="15%" command="wiremix"
              pane size="15%" command="cava"
              pane command="systemctl-tui"
            }
          }
          pane command="nvtop"
        }
      }
    }
  '';
}
