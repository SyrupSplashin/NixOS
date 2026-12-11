{ ... }:
{
  programs.waybar = {
    enable = true;
    style = ./style.css;
    settings.mainBar = {
      layer = "top";
      height = 32;
      spacing = 0;
      modules-left = [
        "custom/logo"
        "hyprland/workspaces"
      ];
      modules-center = [
        "hyprland/window"
      ];
      "hyprland/workspaces" = {
        all-outputs = true;
        move-to-monitor = true;
        format = "";
        format-window-separator = "\n";
      };
      "idle_inhibitor" = {
        format = "{icon}";
        format-icons = {
          activated = "";
          deactivated = "";
        };
      };
      "tray" = {
        spacing = 10;
      };
      "clock" = {
        format = "{:%I:%M %p}";
        tooltip-format = "<big>{:%Y %B}</big>\n<tt><small>{calendar}</small></tt>";
        format-alt = "{:%Y-%m-%d}";
      };
      "network" = {
        format-wifi = "{essid} ({signalStrength}%) ";
        format-ethernet = "{ipaddr}/{cidr} ";
        tooltip-format = "{ifname} via {gwaddr} ";
        format-linked = "{ifname} (No IP) ";
        format-disconnected = "Disconnected ⚠";
        format-alt = "{ifname}: {ipaddr}/{cidr}";
      };
      "pulseaudio" = {
        format = "{volume}% {icon}";
        format-muted = " ";
        format-icons = {
          headphone = "";
          default = [
            ""
            ""
            ""
          ];
        };
        on-click = "easyeffects";
      };
      "custom/logo" = {
        format = "";
      };
    };
  };
}
