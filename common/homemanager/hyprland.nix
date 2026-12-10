{ lib, pkgs, ... }: {
  home.packages = with pkgs; [
    cliphist
    grim
    hyprshot
    libnotify
    pamixer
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
      "$menu" = lib.getExe pkgs.hyprlauncher;
      "$files" = lib.getExe pkgs.thunar;

      monitor = ",highres,auto,1";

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
        "XCURSOR_THEME,everforest-cursors"
        "XCURSOR_SIZE,32"
      ];

      exec-once = [
        (lib.getExe pkgs.hyprpolkitagent)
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
        "col.active_border" = "rgba(39ff88ee)";
        "col.inactive_border" = "rgba(1b2a20ff)";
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
          color = "rgba(080d0bcc)";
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
        "$mod, SPACE, exec, $menu"

        "$mod, M, exec, ${lib.getExe pkgs.chromium} --app=https://music.youtube.com --class=webapp-ytmusic"
        "$mod, Y, exec, ${lib.getExe pkgs.chromium} --app=https://youtube.com --class=webapp-youtube"
        "$mod, W, exec, ${lib.getExe pkgs.chromium} --app=https://web.whatsapp.com --class=webapp-whatsapp"
        "$mod, T, exec, ${lib.getExe pkgs.chromium} --app=https://web.telegram.org --class=webapp-telegram"

        "$mod, Q, killactive"
        "$mod SHIFT, Q, exit"
        "$mod, F, fullscreen"
        "$mod, Backspace, exec, ${lib.getExe' pkgs.psmisc "killall"} waybar || ${lib.getExe pkgs.waybar}"
        "$mod SHIFT, Backspace, exec, ${lib.getExe' pkgs.hyprland "hyprctl"} dispatch exit"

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

        "$mod SHIFT, Escape, movetoworkspace, special"
        "$mod, Escape, togglespecialworkspace"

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
        ", XF86MonBrightnessDown, exec, ${lib.getExe pkgs.brightnessctl} set 5%-"
        ", XF86MonBrightnessUp, exec, ${lib.getExe pkgs.brightnessctl} set +5%"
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
        opacity = 1 1
      }
      windowrule {
        name = thunar-opacity
        match:class = ^(thunar)$
        opacity = 1 1
      }
      windowrule {
        name = modal
        match:class = ^(modal)$
        float = true
        center = true
        size = 920 700
        stay_focused = true
        suppress_event = maximize fullscreen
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
    '';
  };

  home.pointerCursor = {
    name = "everforest-cursors";
    package = pkgs.everforest-cursors;
    size = 24;
    gtk.enable = true;
  };

  gtk = {
    enable = true;
    colorScheme = "dark";
    font = {
      name = "JetBrains Mono";
      size = 13;
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    gtk3.extraCss = ''
      @define-color theme_bg_color #080D0B;
      @define-color theme_fg_color #DCE9DF;
      @define-color theme_base_color #101A15;
      @define-color theme_text_color #DCE9DF;
      @define-color theme_selected_bg_color #1B2A20;
      @define-color theme_selected_fg_color #39FF88;
      @define-color theme_unfocused_selected_bg_color #1B2A20;
      @define-color theme_unfocused_selected_fg_color #8CA995;
      @define-color borders #1B2A20;
      @define-color warning_color #D6A84B;
      @define-color error_color #D6A84B;
      @define-color success_color #39FF88;

      window, .background, decoration {
        background-color: #080D0B;
        color: #DCE9DF;
      }
      headerbar, .titlebar, toolbar, .toolbar, statusbar {
        background-color: #080D0B;
        background-image: none;
        color: #DCE9DF;
        border-color: #1B2A20;
        box-shadow: none;
      }
      button, entry, treeview, .sidebar, .sidebar .view, .path-bar {
        background-color: #101A15;
        background-image: none;
        color: #DCE9DF;
        border-color: #1B2A20;
        border-radius: 0;
        box-shadow: none;
      }
      button:hover, .path-bar button:hover { color: #39FF88; }
      selection, :selected, .view:selected, treeview:selected {
        background-color: #1B2A20;
        color: #39FF88;
      }
      entry { caret-color: #39FF88; }
      scrollbar trough { background-color: #080D0B; }
      scrollbar slider {
        background-color: #1B2A20;
        border-radius: 0;
        min-width: 6px;
        min-height: 6px;
      }

      .thunar .view, .thunar iconview, .thunar treeview.view {
        background-color: #080D0B;
        color: #DCE9DF;
      }
      .thunar .sidebar, .thunar .sidebar .view, .thunar paned > box:first-child {
        background-color: #101A15;
        color: #8CA995;
      }
      .thunar .sidebar .view:selected,
      .thunar .view:selected,
      .thunar iconview:selected,
      .thunar treeview.view:selected {
        background-color: #1B2A20;
        color: #39FF88;
      }
      .thunar toolbar, .thunar headerbar, .thunar .path-bar {
        background-color: #080D0B;
        border-bottom: 1px solid #1B2A20;
      }
      .thunar entry, .thunar button {
        background-color: #1B2A20;
        color: #DCE9DF;
      }
      .thunar button:hover, .thunar .path-bar button:hover { color: #A3E635; }
      .thunar statusbar { color: #8CA995; }
    '';
    gtk4.extraCss = ''
      window, .background { background-color: #080D0B; color: #DCE9DF; }
      headerbar { background-color: #080D0B; color: #DCE9DF; }
      button, entry { background-color: #1B2A20; color: #DCE9DF; border-radius: 0; }
      button:hover { color: #39FF88; }
      selection, :selected { background-color: #1B2A20; color: #39FF88; }
    '';
  };
}
