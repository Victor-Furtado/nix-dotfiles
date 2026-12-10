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
}
