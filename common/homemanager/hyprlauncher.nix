{ lib, pkgs, ... }: {
  services.hyprlauncher = {
    enable = true;
    settings = {
      general.grab_focus = 1;
      cache.enabled = 1;
      ui.window_size = "600 400";
      finders = {
        default_finder = "desktop";
        desktop_icons = 1;
        desktop_terminal = lib.getExe pkgs.kitty;
      };
    };
  };

  xdg.configFile."hypr/hyprtoolkit.conf".text = ''
    background = 0xFF101A15
    base = 0xFF1B2A20
    alternate_base = 0xFF080D0B
    text = 0xFF8CA995
    bright_text = 0xFFDCE9DF
    link_text = 0xFFA3E635
    accent = 0xFF39FF88
    accent_secondary = 0xFFA3E635
    rounding_large = 2
    rounding_small = 0
    font_family = JetBrains Mono
    font_family_monospace = JetBrains Mono
  '';
}
