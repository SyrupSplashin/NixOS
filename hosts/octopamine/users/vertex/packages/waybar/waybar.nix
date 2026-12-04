{ ... }:
{
  programs.waybar.settings.mainBar = {
    output = "DP-2";
    margin-top = 20;
    margin-right = 20;
    margin-left = 20;
    modules-right = [
      "pulseaudio"
      "network"
      "clock"
      "tray"
      "idle_inhibitor"
    ];
    "network".interface = "wlp5s0";
  };
}
