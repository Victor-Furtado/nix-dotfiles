{ lib, pkgs, ... }: {
  home.sessionVariables = {
    EDITOR = "micro";
    TERMINAL = lib.getExe pkgs.kitty;
    LS_COLORS = "di=32:ln=36:so=35:pi=33:ex=92";
  };

  programs.bash = {
    enable = true;
    enableCompletion = true;
    historySize = 10000;
    historyFileSize = 10000;
    historyControl = [ "ignoredups" ];

    shellAliases = {
      ls = "eza --icons --group-directories-first";
      ll = "eza -lh --icons";
      la = "eza -lha --icons";
      cat = "bat";
      grep = "rg";
    };

    initExtra = lib.mkMerge [
      # Syntax highlighting and inline suggestions, in place of the zsh plugins.
      (lib.mkOrder 2000 ''
        source ${pkgs.blesh}/share/blesh/ble.sh
      '')
      # zsh SHARE_HISTORY: write this session's lines and read the other sessions'.
      (lib.mkOrder 2050 ''
        PROMPT_COMMAND="history -a; history -n''${PROMPT_COMMAND:+; $PROMPT_COMMAND}"
      '')
      (lib.mkOrder 2100 ''
        ${lib.getExe pkgs.fastfetch}
      '')
    ];
  };

  programs.eza = {
    enable = true;
    enableBashIntegration = false;
  };

  programs.bat.enable = true;
  programs.ripgrep.enable = true;
  programs.fd.enable = true;
  programs.fastfetch.enable = true;

  programs.starship = {
    enable = true;
    settings = {
      add_newline = true;
      character = {
        success_symbol = "[➜](bold #2e7d32)";
        error_symbol = "[➜](bold #d32f2f)";
      };
      directory = {
        style = "bold #2e7d32";
        truncation_length = 3;
        truncate_to_repo = true;
      };
      git_branch.style = "bold #fbc02d";
      git_status.style = "bold #fbc02d";
      cmd_duration = {
        style = "#9e9e9e";
        min_time = 500;
        show_milliseconds = false;
      };
    };
  };

  programs.fzf = {
    enable = true;
    defaultCommand = "fd --type f --hidden --follow --exclude .git";
    changeDirWidgetCommand = "fd --type d --hidden --follow --exclude .git";
    defaultOptions = [
      "--height=40%"
      "--layout=reverse"
      "--border"
      "--prompt=❯ "
      "--pointer=▶"
      "--marker=✓"
    ];
    colors = {
      "bg+" = "#1f2a1f";
      bg = "#141a14";
      spinner = "#f9e2af";
      hl = "#a6e3a1";
      fg = "#cdd6f4";
      header = "#f9e2af";
      info = "#89b4fa";
      pointer = "#a6e3a1";
      marker = "#f9e2af";
      "fg+" = "#ffffff";
      "hl+" = "#a6e3a1";
    };
    fileWidgetOptions = [
      "--preview 'bat --style=numbers --color=always {} 2>/dev/null || eza -T {}'"
    ];
    changeDirWidgetOptions = [
      "--preview 'eza -T {} | head -200'"
    ];
    historyWidgetOptions = [
      "--preview 'echo {}'"
      "--preview-window=down:3:hidden:wrap"
      "--bind '?:toggle-preview'"
    ];
  };
}
