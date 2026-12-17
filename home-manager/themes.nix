{ pkgs, lib, catppuccin, ... }:
{
  catppuccin.flavor = "mocha";
  catppuccin.enable = true;
  catppuccin.cursors = {
    enable = true;
    flavor = "mocha";
    accent = "dark";
  };
  catppuccin.zed.enable = false;
  catppuccin.hyprland.enable = false;
}
