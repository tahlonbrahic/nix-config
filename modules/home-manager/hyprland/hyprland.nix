{ inputs, osConfig, pkgs, ... }:

{
  imports = [
    inputs.noctalia.homeModules.default
    ./displays.nix
  ];

  programs = {
    noctalia = {
      enable = true;
 
      # recommendedServices.enable = true;

      extraPackages = with pkgs; [
        gpu-screen-recorder
        mpvpaper
        (python3.withPackages (ps: [ps.pillow]))
      ];

      settings = {
        bar.default = {
          start = [
            "launcher"
            "wallpaper"
            "display_manager"
            "workspaces"
          ];
          center = [
            "clock"
          ];
          end = [
            "phone_connect"
            "media"
            "tray"
            "notifications"
            "clipboard"
            "network"
            "bluetooth"
            "volume"
            "brightness"
            "battery"
            "control-center"
            "session"
          ];
        };
        
        widget = {
          display_manager.type = "jonilchan/display-manager:widget";
          phone_connect.type = "icefish/phone-connect:bar";
        };

        plugins = {
          enabled = [
            "icefish/phone-connect"
            "jonilchan/display-manager"
            "kenn/keybind-cheatsheet"
            "knyrps/nix-search"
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
