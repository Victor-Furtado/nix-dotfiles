{ ... }: {
  programs.waybar = {
    enable = true;
    systemd.enable = true;
    settings.mainBar = {
      position = "top";
      layer = "top";
      height = 1;
      margin-top = 0;
      margin-bottom = 0;
      margin-left = 0;
      margin-right = 0;
      modules-left = [
        "custom/nixicon"
        "hyprland/workspaces"
        "cpu"
        "memory"
        "disk"
      ];
      modules-center = [
        "clock"
      ];
      modules-right = [
        "tray"
        "network"
        "bluetooth"
        "pulseaudio"
        "battery"
      ];

      clock = {
        calendar.format.today = "<span color='#39FF88'><b><u>{}</u></b></span>";
        format = " {:%H:%M}";
        tooltip = true;
        tooltip-format = "<big>{:%Y %B}</big>\n<tt><small>{calendar}</small></tt>";
        format-alt = " {:%d/%m}";
        format-alt-click = "click-right";
        on-click = "kitty --class modal --override remember_window_size=no -e bash -c 'curl -fsS \"https://wttr.in/Sao_Paulo?0q\"; printf \"\\npress enter to close \"; read'";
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

      memory = {
        format = " {}%";
        format-alt = " {used}/{total} GiB";
        format-alt-click = "click-right";
        interval = 5;
        on-click = "kitty --class modal --override remember_window_size=no -e btop";
      };

      cpu = {
        format = " {usage}%";
        format-alt = " {avg_frequency} GHz";
        format-alt-click = "click-right";
        interval = 5;
        on-click = "kitty --class modal --override remember_window_size=no -e btop";
      };

      disk = {
        format = "󰋊 {}%";
        format-alt = "󰋊 {used}/{total} GiB";
        format-alt-click = "click-right";
        interval = 5;
        path = "/";
        on-click = "kitty --class modal --override remember_window_size=no -e btop";
      };

      network = {
        format-wifi = " {essid} ({signalStrength}%)";
        format-ethernet = "{ifname}: {ipaddr}/{cidr} ";
        format-linked = "{ifname} (No IP) ";
        format = " ";
        format-disconnected = " ";
        format-alt = "{ifname}: {ipaddr}/{cidr}";
        on-click = "kitty --class modal --override remember_window_size=no -e nmtui";
        on-click-right = "wl-copy $(ip -4 -o addr show scope global | awk '{print $4}' | cut -d/ -f1 | head -n1)";
        tooltip-format = " {bandwidthUpBits}  {bandwidthDownBits}\n{ifname}\n{ipaddr}/{cidr}\n";
        tooltip-format-wifi = " {essid} {frequency}MHz\nStrength: {signaldBm}dBm ({signalStrength}%)\nIP: {ipaddr}/{cidr}\n {bandwidthUpBits}  {bandwidthDownBits}";
        interval = 10;
      };

      bluetooth = {
        format = "";
        format-disabled = "";
        format-off = "";
        format-connected = " {device_alias}";
        format-connected-battery = " {device_alias} {device_battery_percentage}%";
        tooltip-format = "{controller_alias}\t{controller_address}";
        tooltip-format-connected = "{controller_alias}\t{controller_address}\n\n{device_enumerate}";
        tooltip-format-enumerate-connected = "{device_alias}\t{device_address}";
        on-click = "kitty --class modal --override remember_window_size=no -e bluetui";
      };

      tray = {
        icon-size = 20;
        spacing = 8;
      };

      pulseaudio = {
        format = "{icon}{volume}%";
        format-muted = "{volume}%";
        format-icons.default = [ " " ];
        scroll-step = 5;
        on-click = "kitty --class modal --override remember_window_size=no -e wiremix";
      };

      battery = {
        states = {
          good = 95;
          warning = 30;
          critical = 15;
        };
        format = "{icon} {capacity}%";
        format-charging = "{capacity}% 󱐌";
        format-plugged = "{capacity}% 󱐌";
        format-alt = "{icon} {time}";
        format-icons = [ "" "" "" "" "" ];
      };

      "custom/nixicon" = {
        format = "󱄅";
        tooltip = true;
        tooltip-format = "ARE YOU READY?";
        on-click = "kitty --class modal --override remember_window_size=no";
      };

      backlight = {
        format = "<span color=\"#A3E635\"> {icon} {percent}%</span>";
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
        opacity: 1;
      }

      window#waybar {
        background: #080D0B;
        color: #DCE9DF;
      }

      #workspaces {
        font-size: 1rem;
        padding: 0 .1rem;
}
      #workspaces button {
        color: #8CA995;
        padding: 0 .1rem;
}
      #workspaces button.empty {
        color: #1B2A20;
      }
      #workspaces button.active {
        color: #39FF88;
      }
      #workspaces button.urgent {
        color: #D6A84B;
      }

      #tray,
      #pulseaudio,
      #network,
      #bluetooth,
      #cpu,
      #memory,
      #disk,
      #clock,
      #battery {
        font-size: 1rem;
        color: #DCE9DF;
      }

      #cpu,
      #memory,
      #disk,
      #network,
      #bluetooth.connected,
      #clock {
        color: #39FF88;
      }

      #network.disconnected,
      #network.disabled,
      #network.linked,
      #bluetooth.off,
      #bluetooth.disabled,
      #pulseaudio.muted {
        color: #8CA995;
      }

      #battery.charging,
      #battery.plugged {
        color: #A3E635;
      }

      #cpu {
        padding: 0 1rem;
      }
      #memory {
        padding: 0 1rem;
      }
      #disk {
        padding: 0 1rem;
      }

      #tray {
        padding: 0 2rem;
      }

      #pulseaudio {
        padding: 0 1rem;
      }
      #battery {
        padding: 0 1rem;
      }
      #network {
        padding: 0 1rem;
      }
      #bluetooth {
        padding: 0 1rem;
      }

      #clock {
        padding: 0 1rem;
      }

      #workspaces,
      #cpu,
      #memory,
      #disk,
      #network,
      #bluetooth,
      #pulseaudio,
      #battery {
        border-left: 1px solid #8CA995;
      }

      #custom-nixicon {
        font-size: 1.5rem;
        color: #A3E635;
        padding: 0 1rem;
      }

      #battery.warning,
      #battery.critical {
        color: #D6A84B;
      }

      tooltip {
        background: #101A15;
        border: 1px solid #1B2A20;
      }
      tooltip label {
        color: #DCE9DF;
      }
    '';
  };

}
