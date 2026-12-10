{ lib, pkgs, ... }:
let
  kitty = lib.getExe pkgs.kitty;
  modal = "${kitty} --class modal --override remember_window_size=no -e";

  runCommand = pkgs.writeShellScript "hyprlauncher-commands" ''
    choice=$(compgen -c | sort -u | ${lib.getExe pkgs.hyprlauncher} -m) || exit 0
    case "$choice" in
      ""|"Exited without selection") exit 0 ;;
    esac
    exec ${modal} bash -c 'command "$1"; printf "\npress enter to close "; read' _ "$choice"
  '';

  # Desktop Exec lines reject # ? ; outside double quotes, so these stay in scripts.
  weather = pkgs.writeShellScript "hyprlauncher-weather" ''
    exec ${modal} bash -c 'curl -fsS "https://wttr.in/Sao_Paulo?0q"; printf "\npress enter to close "; read'
  '';

  nixShell = attr: pkgs.writeShellScript "hyprlauncher-nix-${attr}" ''
    exec ${modal} nix shell nixpkgs#${attr}
  '';

  term = name: exec: icon: {
    inherit name icon;
    inherit exec;
    terminal = false;
    type = "Application";
  };
in
{
  home.packages = [ pkgs.papirus-icon-theme ];

  services.hyprlauncher = {
    enable = true;
    settings = {
      general.grab_focus = 1;
      cache.enabled = 1;
      ui.window_size = "680 420";
      finders = {
        default_finder = "desktop";
        desktop_icons = true;
        desktop_terminal = modal;
        math_prefix = "=";
        unicode_prefix = ".";
        font_prefix = "'";
      };
    };
  };

  xdg.desktopEntries = {
    btop = term "System monitor" "${modal} ${lib.getExe pkgs.btop}" "utilities-system-monitor";
    nmtui = term "Network" "${modal} ${pkgs.networkmanager}/bin/nmtui" "network-wireless";
    bluetui = term "Bluetooth" "${modal} ${lib.getExe pkgs.bluetui}" "bluetooth";
    wiremix = term "Audio" "${modal} ${lib.getExe pkgs.wiremix}" "multimedia-volume-control";
    weather = term "Weather" "${weather}" "weather-few-clouds";
    commands = term "Commands" "${runCommand}" "utilities-terminal";
    nix-node = term "Node LTS" "${nixShell "nodejs_24"}" "utilities-terminal";
    nix-go = term "Go" "${nixShell "go"}" "utilities-terminal";
    nix-py = term "Python" "${nixShell "python3"}" "utilities-terminal";
  };

  xdg.configFile."hypr/hyprtoolkit.conf".text = ''
    background = 0xFF080D0B
    base = 0xFF101A15
    alternate_base = 0xFF1B2A20
    text = 0xFFDCE9DF
    bright_text = 0xFFDCE9DF
    link_text = 0xFFA3E635
    accent = 0xFF39FF88
    accent_secondary = 0xFFA3E635
    rounding_large = 0
    rounding_small = 0
    font_family = JetBrains Mono
    font_family_monospace = JetBrains Mono
    font_size = 13
    small_font_size = 11
    icon_theme = Papirus-Dark
  '';
}
