{ lib, pkgs, ... }: {
  home.packages = with pkgs; [
    fuzzel
    networkmanagerapplet
  ];

  programs.kitty.enable = true;

  wayland.systemd.target = "hyprland-session.target";

  programs.waybar = {
    enable = true;
    systemd.enable = true;
    settings.mainBar = {
      layer = "top";
      position = "top";
      modules-left = [ "hyprland/workspaces" ];
      modules-center = [ "clock" ];
      modules-right = [ "pulseaudio" "network" "battery" "tray" ];

      "hyprland/workspaces".format = "{name}";
      clock.format = "{:%a %d %b  %H:%M}";
      battery.format = "{capacity}%";
      network = {
        format-wifi = "{essid}";
        format-ethernet = "eth";
        format-disconnected = "offline";
      };
      pulseaudio.format = "{volume}%";
    };
  };

  wayland.windowManager.hyprland = {
    enable = true;
    # Installed by the NixOS module (programs.hyprland).
    package = null;
    portalPackage = null;
    # stateVersion 26.05 would otherwise generate a Lua config.
    configType = "hyprlang";

    settings = {
      "$mod" = "SUPER";
      monitor = ",preferred,auto,1";

      input = {
        kb_layout = "br";
        follow_mouse = 1;
        touchpad.natural_scroll = true;
      };

      general = {
        gaps_in = 4;
        gaps_out = 8;
        border_size = 2;
      };

      decoration.rounding = 8;

      exec-once = [
        (lib.getExe pkgs.hyprpolkitagent)
        "${lib.getExe' pkgs.networkmanagerapplet "nm-applet"} --indicator"
      ];

      bind = [
        "$mod, Return, exec, ${lib.getExe pkgs.kitty}"
        "$mod, D, exec, ${lib.getExe pkgs.fuzzel}"
        "$mod, Q, killactive"
        "$mod SHIFT, E, exit"
        "$mod, F, fullscreen"
        "$mod, Space, togglefloating"
        "$mod, H, movefocus, l"
        "$mod, L, movefocus, r"
        "$mod, K, movefocus, u"
        "$mod, J, movefocus, d"
      ] ++ (builtins.genList (i:
        let n = toString (i + 1);
        in "$mod, ${n}, workspace, ${n}"
      ) 9);

      bindel = [
        ", XF86AudioRaiseVolume, exec, wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"
        ", XF86AudioLowerVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
        ", XF86MonBrightnessUp, exec, brightnessctl set 5%+"
        ", XF86MonBrightnessDown, exec, brightnessctl set 5%-"
      ];

      bindl = [
        ", XF86AudioMute, exec, wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
      ];

      bindm = [
        "$mod, mouse:272, movewindow"
        "$mod, mouse:273, resizewindow"
      ];
    };
  };
}
