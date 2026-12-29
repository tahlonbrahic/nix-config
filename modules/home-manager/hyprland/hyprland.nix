{ inputs, osConfig, pkgs, ... }:

{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  programs = {
    hyprlock = {
      enable = true;
      settings = {};
    };

    noctalia = {
      enable = true;

      extraPackages = with pkgs; [
        gpu-screen-recorder
        mpvpaper
      ];

      settings = {
        plugins = {
          enabled = [
            "icefish/phone-connect"
            "kenn/keybind-cheatsheet"
            "noctalia/mpvpaper"
            "noctalia/notes"
            "noctalia/screen_recorder"
            "noctalia/wallhaven"
          ];

          source = [
            {
              enabled = true;
              kind = "path";
              location = "${inputs.noctalia-community-plugins}";
              name = "community";
            }
            {
              enabled = true;
              kind = "path";
              location = "${inputs.noctalia-plugins}";
              name = "official";
            }
          ];
        };

        wallpaper = {
          default.path = "${osConfig.stylix.image}";
          enabled = true;
        };
      };

      systemd.enable = true;
    };
  };

  wayland.windowManager.hyprland = {
    configType = "lua";
    enable = true;
    extraConfig = builtins.readFile ./hyprland.lua;
    package = null;
    portalPackage = null;
  };
}
