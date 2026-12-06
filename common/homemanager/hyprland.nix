{ lib, pkgs, ... }: {
  home.packages = with pkgs; [
    cliphist
    grim
    hyprshot
    libnotify
    networkmanagerapplet
    pamixer
    pavucontrol
    playerctl
    slurp
    swaybg
    thunar
    wl-clipboard
    wlsunset
  ];

  wayland.systemd.target = "hyprland-session.target";

  services.dunst.enable = true;

  wayland.windowManager.hyprland = {
    enable = true;
    # Installed by the NixOS module (programs.hyprland).
    package = null;
    portalPackage = null;
    # stateVersion 26.05 would otherwise generate a Lua config.
    configType = "hyprlang";

    settings = {
      "$mod" = "SUPER";
      "$term" = lib.getExe pkgs.kitty;
      "$menu" = lib.getExe pkgs.wofi;
      "$files" = lib.getExe pkgs.thunar;

      monitor = ",preferred,auto,auto";

      env = [
        "XDG_CURRENT_DESKTOP,Hyprland"
        "XDG_SESSION_TYPE,wayland"
        "XDG_SESSION_DESKTOP,Hyprland"
        "GDK_BACKEND,wayland"
        "QT_QPA_PLATFORM,wayland"
        "QT_WAYLAND_DISABLE_WINDOWDECORATION,1"
        "QT_AUTO_SCREEN_SCALE_FACTOR,1"
        "SDL_VIDEODRIVER,wayland"
        "_JAVA_AWT_WM_NONREPARENTING,1"
        "MOZ_ENABLE_WAYLAND,1"
        "NIXOS_OZONE_WL,1"
        "OZONE_PLATFORM,wayland"
      ];

      exec-once = [
        (lib.getExe pkgs.hyprpolkitagent)
        "${lib.getExe' pkgs.networkmanagerapplet "nm-applet"} --indicator"
        "${lib.getExe pkgs.wlsunset} -t 5200 -S 9:00 -s 19:30"
        "${lib.getExe' pkgs.wl-clipboard "wl-paste"} --type text --watch ${lib.getExe pkgs.cliphist} store"
        "${lib.getExe' pkgs.wl-clipboard "wl-paste"} --type image --watch ${lib.getExe pkgs.cliphist} store"
      ];

      input = {
        kb_layout = "br";
        follow_mouse = 1;
        sensitivity = 0;
        force_no_accel = true;
        touchpad.natural_scroll = true;
      };

      general = {
        gaps_in = 3;
        gaps_out = 1;
        border_size = 2;
        "col.active_border" = "rgba(33ccffee) rgba(00ff99ee) 45deg";
        "col.inactive_border" = "rgba(595959aa)";
        layout = "dwindle";
        allow_tearing = false;
      };

      misc = {
        disable_hyprland_logo = true;
        disable_splash_rendering = true;
        mouse_move_enables_dpms = true;
        vrr = 0;
        animate_manual_resizes = true;
        mouse_move_focuses_monitor = true;
        enable_swallow = true;
        swallow_regex = "^(kitty)$";
      };

      decoration = {
        rounding = 0;
        shadow = {
          enabled = true;
          offset = "1 2";
          range = 10;
          render_power = 5;
          color = "rgba(1a1a1aee)";
        };
        blur = {
          enabled = true;
          size = 1;
          passes = 1;
          brightness = 1;
          contrast = "1.400";
          ignore_opacity = true;
          noise = 0;
          xray = true;
        };
      };

      animations = {
        enabled = true;
        bezier = [
          "wind, 0.05, 0.9, 0.1, 1.05"
          "winIn, 0.1, 1.1, 0.1, 1.1"
          "winOut, 0.3, -0.3, 0, 1"
          "liner, 1, 1, 1, 1"
        ];
        animation = [
          "windows, 1, 6, wind, slide"
          "windowsIn, 1, 6, winIn, slide"
          "windowsOut, 1, 5, winOut, slide"
          "windowsMove, 1, 5, wind, slide"
          "border, 1, 1, liner"
          "borderangle, 1, 30, liner, loop"
          "fade, 1, 10, default"
          "workspaces, 1, 5, wind"
        ];
      };

      gesture = [
        "3, horizontal, workspace"
      ];

      dwindle.preserve_split = true;

      master.new_status = "master";

      bind = [
        "$mod, Return, exec, $term"
        "$mod, E, exec, $files"
        "$mod, SPACE, exec, pkill wofi || $menu"
        "$mod, D, exec, $menu"

        "$mod, Q, killactive"
        "$mod SHIFT, Q, exit"
        "$mod, F, fullscreen"
        "$mod, Space, togglefloating"
        "$mod, P, pseudo"
        "$mod, S, layoutmsg, togglesplit"
        "$mod SHIFT, Space, workspaceopt, allfloat"
        "$mod SHIFT, P, workspaceopt, allpseudo"

        "$mod, Tab, cyclenext"
        "$mod, G, togglegroup"

        "$mod, left, movefocus, l"
        "$mod, right, movefocus, r"
        "$mod, up, movefocus, u"
        "$mod, down, movefocus, d"
        "$mod SHIFT, left, movewindow, l"
        "$mod SHIFT, right, movewindow, r"
        "$mod SHIFT, up, movewindow, u"
        "$mod SHIFT, down, movewindow, d"
        "$mod CTRL, left, resizeactive, -20 0"
        "$mod CTRL, right, resizeactive, 20 0"
        "$mod CTRL, up, resizeactive, 0 -20"
        "$mod CTRL, down, resizeactive, 0 20"

        "$mod, minus, movetoworkspace, special"
        "$mod, equal, togglespecialworkspace"

        "$mod, 1, workspace, 1"
        "$mod, 2, workspace, 2"
        "$mod, 3, workspace, 3"
        "$mod, 4, workspace, 4"
        "$mod, 5, workspace, 5"
        "$mod, 6, workspace, 6"
        "$mod, 7, workspace, 7"
        "$mod, 8, workspace, 8"
        "$mod, 9, workspace, 9"
        "$mod, 0, workspace, 10"
        "$mod ALT, up, workspace, e+1"
        "$mod ALT, down, workspace, e-1"
        "$mod SHIFT, 1, movetoworkspace, 1"
        "$mod SHIFT, 2, movetoworkspace, 2"
        "$mod SHIFT, 3, movetoworkspace, 3"
        "$mod SHIFT, 4, movetoworkspace, 4"
        "$mod SHIFT, 5, movetoworkspace, 5"
        "$mod SHIFT, 6, movetoworkspace, 6"
        "$mod SHIFT, 7, movetoworkspace, 7"
        "$mod SHIFT, 8, movetoworkspace, 8"
        "$mod SHIFT, 9, movetoworkspace, 9"
        "$mod SHIFT, 0, movetoworkspace, 10"
        "$mod, period, workspace, e+1"
        "$mod, comma, workspace, e-1"
        "$mod, mouse_down, workspace, e+1"
        "$mod, mouse_up, workspace, e-1"

        ", Print, exec, ${lib.getExe pkgs.hyprshot} -m region --clipboard-only"
        ", XF86AudioLowerVolume, exec, ${lib.getExe pkgs.pamixer} -ud 3"
        ", XF86AudioRaiseVolume, exec, ${lib.getExe pkgs.pamixer} -ui 3"
        ", XF86AudioMute, exec, ${lib.getExe pkgs.pamixer} -t"
        ", XF86AudioPlay, exec, ${lib.getExe pkgs.playerctl} play-pause"
        ", XF86AudioNext, exec, ${lib.getExe pkgs.playerctl} next"
        ", XF86AudioPrev, exec, ${lib.getExe pkgs.playerctl} previous"
        ", XF86MonBrightnessDown, exec, ${lib.getExe pkgs.brightnessctl} set 1%-"
        ", XF86MonBrightnessUp, exec, ${lib.getExe pkgs.brightnessctl} set +1%"
      ];

      bindm = [
        "$mod, mouse:272, movewindow"
        "$mod, mouse:273, resizewindow"
      ];

    };

    extraConfig = ''
      layerrule {
        name = waybar-blur
        match:namespace = waybar
        blur = true
      }

      windowrule {
        name = firefox-opacity
        match:class = ^(firefox)$
        opacity = 0.9 0.9
      }
      windowrule {
        name = thunar-opacity
        match:class = ^(thunar)$
        opacity = 0.8 0.8
      }
      windowrule {
        name = pavucontrol
        match:class = ^(pavucontrol)$
        opacity = 0.8 0.7
        float = true
        size = 800 500
      }
      windowrule {
        name = volume-control
        match:title = ^(Volume Control)$
        float = true
        move = 20% 20%
        size = 800 500
      }
      windowrule {
        name = float-dialogs
        match:title = ^(Picture-in-Picture|DevTools|Open File|Save File|File Operation Progress)$
        float = true
      }
      windowrule {
        name = float-dialog-classes
        match:class = ^(file_progress|confirm|dialog|download|notification|error)$
        float = true
      }
      windowrule {
        name = firefox-workspace
        match:class = ^(firefox)$
        workspace = 1
        idle_inhibit = fullscreen
      }
      windowrule {
        name = mpv-idle
        match:class = ^(mpv)$
        idle_inhibit = focus
      }
    '';
  };
}
