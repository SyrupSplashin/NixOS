{ ... }:
{
  services.hypridle.settings.listener = [
    {
      timeout = 300; # 5mins
      on-timeout = "loginctl lock-session";
    }
    {
      timeout = 450; # 7.5mins
      on-timeout = "hyprctl dispatch dpms off";
      on-resume = "hyprctl dispatch dpms on";
    }
  ];
}
