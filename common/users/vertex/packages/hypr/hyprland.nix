{ ... }:
{
  wayland.windowManager.hyprland.enable = true;

  # Link the common Lua configuration into ~/.config/hypr/
  # Each host provides ~/.config/hypr/device.lua via its own hyprland.nix
  xdg.configFile."hypr/common.lua".source = ./hyprland.lua;

  # Entrypoint file that Hyprland reads
  xdg.configFile."hypr/hyprland.lua".text = ''
    -- Load base configuration
    dofile(os.getenv("HOME") .. "/.config/hypr/common.lua")

    -- Load host/device overrides
    dofile(os.getenv("HOME") .. "/.config/hypr/device.lua")
  '';
}
