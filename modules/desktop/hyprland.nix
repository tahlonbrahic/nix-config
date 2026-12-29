{ config, pkgs, inputs, ... }:

{
  environment.pathsToLink = [ "/share/applications" "/share/xdg-desktop-portal" ];

  home-manager.users.tahlon = {
    editorconfig.enable = true;
    imports = [ inputs.noctalia.homeModules.default ];
    nix.assumeXdg = true;

    programs = {
      hyprlock = {
        enable = true;
        settings = {};
      };

      kitty = {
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
            default.path = "${config.stylix.image}";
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

      # use the packages from programs.hyprland above
      package = null;

      portalPackage = null;
    };
  };

  programs = {
    dconf.enable = true;

    gpu-screen-recorder.enable = true;
    hyprland.enable = true;
  };

  environment.systemPackages = with pkgs; [
    brightnessctl
    chromium
    cliphist
    discord
    grim
    hyprpicker
    hyprshutdown
    hyprsunset
    kitty
    pamixer
    pavucontrol
    playerctl
    slurp
    swappy
    tor-browser
    wl-clipboard
  ];

  services = {
    displayManager = {
      defaultSession = "hyprland";
    };

    flatpak.enable = true;
    gvfs.enable = true;

    libinput.enable = true;

    tumbler.enable = true;

    upower.enable = true;
  };

  systemd.user.services.hyprpolkitagent = {
    after = [ "graphical-session.target" ];
    description = "Hyprpolkitagent - Polkit authentication agent";

    serviceConfig = {
      ExecStart = "${pkgs.hyprpolkitagent}/libexec/hyprpolkitagent";
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 10;
      Type = "simple";
    };

    # Plasma has its own agent, so only start this one under Hyprland
    unitConfig.ConditionEnvironment = "XDG_CURRENT_DESKTOP=Hyprland";

    wantedBy = [ "graphical-session.target" ];
    wants = [ "graphical-session.target" ];
  };

  xdg = {
    portal = {
      config.hyprland = {
        default = [ "hyprland" "gtk" ];
        "org.freedesktop.impl.portal.FileChooser" = "gtk";
        "org.freedesktop.impl.portal.OpenURI" = "gtk";
        "org.freedesktop.impl.portal.Print" = "gtk";
      };

      enable = true;
      extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
      xdgOpenUsePortal = true;
    };
  };
}

