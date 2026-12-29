{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    artix-games-launcher
    bolt-launcher
    bottles
    discord
    heroic
    (lutris.override {
      extraPkgs = pkgs: [ pkgs.gamemode ];
    })
    mangohud
    prismlauncher
    protonplus
    protontricks
    protonup-ng
    # retroarch-full
    runelite
    satisfactorymodmanager
    steam-rom-manager
    steam-run
    steam-tui
    steamcmd
    steamtinkerlaunch
  ];

  programs = {
    gamemode = {
      enable = true;
      enableRenice = true;

      settings = {
        general = {
          renice = 15;
          softrealtime = "auto";
        };

        gpu = {
          apply_gpu_optimizations = "accept-responsibility";
          gpu_device = 0;
        };
      };
    };

    gamescope = {
      capSysNice = true;
      enable = true;
    };

    opengamepadui = {
      enable = true;
    };

    steam = {
      enable = true;
      gamescopeSession.enable = true;
      protontricks.enable = true;
    };
  };

  hardware.xone.enable = true;
}

