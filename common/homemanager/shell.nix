{ lib, pkgs, ... }: {
  home.sessionVariables = {
    EDITOR = "micro";
    TERMINAL = lib.getExe pkgs.kitty;
    LS_COLORS = "di=38;2;57;255;136:ln=38;2;163;230;53:so=38;2;214;168;75:pi=38;2;140;169;149:ex=38;2;220;233;223";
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

      nix-node = "nix shell nixpkgs#nodejs_24";
      nix-go = "nix shell nixpkgs#go";
      nix-py = "nix shell nixpkgs#python3";
      nix-dev = "nix shell nixpkgs#nodejs_24 nixpkgs#go nixpkgs#python3";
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
  programs.fastfetch = {
    enable = true;
    settings = {
      display = {
        brightColor = false;
        separator = "  ";
        color = {
          title = "#39FF88";
          keys = "#8CA995";
          output = "#DCE9DF";
          separator = "#1B2A20";
        };
      };
      modules = [
        "title"
        "separator"
        "os"
        "host"
        "kernel"
        "uptime"
        "packages"
        "shell"
        "de"
        "wm"
        "terminal"
        "cpu"
        "gpu"
        "memory"
        "disk"
        "battery"
        "break"
        "colors"
      ];
    };
  };

  programs.starship = {
    enable = true;
    settings = {
      add_newline = true;
      character = {
        success_symbol = "[➜](bold #39FF88)";
        error_symbol = "[➜](bold #D6A84B)";
      };
      directory = {
        style = "bold #39FF88";
        truncation_length = 3;
        truncate_to_repo = true;
      };
      git_branch.style = "bold #A3E635";
      git_status.style = "bold #D6A84B";
      cmd_duration = {
        style = "#8CA995";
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
      "bg+" = "#1B2A20";
      bg = "#080D0B";
      spinner = "#D6A84B";
      hl = "#39FF88";
      fg = "#8CA995";
      header = "#D6A84B";
      info = "#A3E635";
      pointer = "#39FF88";
      marker = "#A3E635";
      "fg+" = "#DCE9DF";
      "hl+" = "#39FF88";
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
