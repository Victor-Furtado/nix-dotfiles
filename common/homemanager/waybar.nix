{ ... }: {
  programs.waybar = {
    enable = true;
    systemd.enable = true;
    settings.mainBar = {
      position = "top";
      layer = "top";
      height = 3;
      margin-top = 0;
      margin-bottom = 0;
      margin-left = 0;
      margin-right = 0;
      modules-left = [
        "hyprland/workspaces"
        "cpu"
        "memory"
        "disk"
      ];
      modules-center = [
        "clock"
      ];
      modules-right = [
        "temperature"
        "tray"
        "custom/playerctl"
        "pulseaudio"
        "network"
        "battery"
      ];

      clock = {
        calendar.format.today = "<span color='#b4befe'><b><u>{}</u></b></span>";
        format = " {:%H:%M}";
        tooltip = true;
        tooltip-format = "<big>{:%Y %B}</big>\n<tt><small>{calendar}</small></tt>";
        format-alt = " {:%d/%m}";
      };

      "hyprland/workspaces" = {
        active-only = false;
        all-outputs = true;
        disable-scroll = false;
        on-scroll-up = "hyprctl dispatch workspace -1";
        on-scroll-down = "hyprctl dispatch workspace +1";
        format = "{icon}";
        on-click = "activate";
        sort-by-number = true;
        format-icons = {
          "1" = "1";
          "2" = "2";
          "3" = "3";
          "4" = "4";
          "5" = "5";
          "6" = "6";
          "7" = "7";
          "8" = "8";
          "9" = "9";
          "0" = "0";
          urgent = "";
          # active = "  ";
          default = "󰧞";
        };
      };

      persistent-workspaces = {
        "1" = [ ];
        "2" = [ ];
        "3" = [ ];
        "4" = [ ];
        "5" = [ ];
      };

      temperature = {
        interval = 4;
        critical-threshold = 80;
        format-critical = "<span color=\"#b4befe\">{temperatureC}°C </span>";
        format = "<span color=\"#b4befe\">{temperatureC}°C </span>";
        format-icons = [ "" "" "" ];
        max-length = 7;
        min-length = 7;
      };

      memory = {
        format = " {}%";
        format-alt = " {used}/{total} GiB";
        interval = 5;
      };

      cpu = {
        format = " {usage}%";
        format-alt = " {avg_frequency} GHz";
        interval = 5;
      };

      disk = {
        format = "󰋊 {}%";
        format-alt = "󰋊 {used}/{total} GiB";
        interval = 5;
        path = "/";
      };

      network = {
        format-wifi = " {essid} ({signalStrength}%)";
        format-ethernet = "{ifname}: {ipaddr}/{cidr} ";
        format-linked = "{ifname} (No IP) ";
        format = " ";
        format-disconnected = " ";
        format-alt = "{ifname}: {ipaddr}/{cidr}";
        on-click = "wl-copy $(ip -4 -o addr show scope global | awk '{print $4}' | cut -d/ -f1 | head -n1)";
        on-click-right = "nmtui";
        tooltip-format = " {bandwidthUpBits}  {bandwidthDownBits}\n{ifname}\n{ipaddr}/{cidr}\n";
        tooltip-format-wifi = " {essid} {frequency}MHz\nStrength: {signaldBm}dBm ({signalStrength}%)\nIP: {ipaddr}/{cidr}\n {bandwidthUpBits}  {bandwidthDownBits}";
        interval = 10;
      };

      tray = {
        icon-size = 20;
        spacing = 8;
      };

      pulseaudio = {
        format = "{icon} {volume}%";
        format-muted = "  {volume}%";
        format-icons.default = [ " " ];
        scroll-step = 5;
        on-click = "pavucontrol";
      };

      "custom/playerctl" = {
        format = "{icon}";
        return-type = "json";
        max-length = 64;
        exec = "playerctl -a metadata --format '{\"text\": \"{{artist}} - {{markup_escape(title)}}\", \"tooltip\": \"{{playerName}} : {{markup_escape(title)}}\", \"alt\": \"{{status}}\", \"class\": \"{{status}}\"}' -F";
        on-click-middle = "playerctl play-pause";
        on-click = "playerctl previous";
        on-click-right = "playerctl next";
        format-icons = {
          Playing = "<span foreground='#E5B9C6'>󰒮 󰐌 󰒭</span>";
          Paused = "<span foreground='#928374'>󰒮 󰏥 󰒭</span>";
        };
      };

      battery = {
        states = {
          good = 95;
          warning = 30;
          critical = 15;
        };
        format = "{icon}  {capacity}%";
        format-charging = "{capacity}% 󱐌";
        format-plugged = "{capacity}% 󱐌";
        format-alt = "{icon} {time}";
        format-icons = [ "" "" "" "" "" ];
      };

      backlight = {
        format = "<span color=\"#b4befe\"> {icon} {percent}%</span>";
        format-alt = " {percent}% {icon}";
        format-alt-click = "click-right";
        format-icons = [ "󰃜" "󰃛" "󰃚" ];
        on-scroll-down = "brightnessctl s 5%-";
        on-scroll-up = "brightnessctl s +5%";
      };
    };

    style = ''
      * {
        border: none;
        border-radius: 0px;
        padding: 0;
        margin: 0;
        min-height: 0px;
        font-family: "JetBrainsMono Nerd Font";
        font-weight: bold;
        opacity: 0.98;
      }

      window#waybar {
        background: none;
      }

      #workspaces {
        font-size: 18px;
        padding-left: 15px;
      }
      #workspaces button {
        color: #cdd6f4;
        padding-left: 6px;
        padding-right: 6px;
      }
      #workspaces button.empty {
        color: #6c7086;
      }
      #workspaces button.active {
        color: #b4befe;
      }

      #tray,
      #pulseaudio,
      #network,
      #cpu,
      #memory,
      #disk,
      #clock,
      #battery {
        font-size: 15px;
        color: #cdd6f4;
      }

      #cpu {
        padding-left: 15px;
        padding-right: 9px;
        margin-left: 7px;
      }
      #memory {
        padding-left: 9px;
        padding-right: 9px;
      }
      #disk {
        padding-left: 9px;
        padding-right: 15px;
      }

      #tray {
        padding: 0 20px;
        margin-left: 7px;
      }

      #pulseaudio {
        padding-left: 15px;
        padding-right: 9px;
        margin-left: 7px;
      }
      #battery {
        padding-left: 9px;
        padding-right: 9px;
      }
      #network {
        padding-left: 9px;
        padding-right: 30px;
      }

      #clock {
        padding-left: 9px;
        padding-right: 15px;
      }
    '';
  };
}
