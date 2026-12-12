{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
{
  home-manager = {
    users = {
      "tahlon" = {
        programs = {
          freetube.enable = true;
          lapce.enable = true;
          sioyek.enable = true;

          script-directory = {
            enable = true;
          };

          librewolf = {
            profiles = {
              i2p = {
                id = 1;
                name = "i2p";
                settings = {
                  "dom.security.https_only_mode_ever_enabled" = false;
                  "network.proxy.socks_port" = 4447;
                  "network.proxy.http_port" = 4444;
                  "keyword.enabled" = true;
                };
              };
            };
          };
        };

        services = {
          kanshi.enable = true;
        };

      gaming.enable = true;
      home.packages = [ pkgs.nwg-displays ];

        #systemd.user.services.ashell = {
        #  Unit = {
        #    Description = "ashell status bar";
        #    Documentation = "https://github.com/MalpenZibo/ashell/tree/0.4.1";
        #    After = ["hyprland-session.target"];
        #  };

        #  Service = {
        #    ExecStart = "${lib.getExe pkgs.ashell}";
        #    Restart = "on-failure";
        #  };

        #  Install.WantedBy = ["hyprland-session.target"];
        #};
        hydenix.hm.hyprland = {
          monitors.overrideConfig = lib.mkForce ''
            monitor=eDP-1,1920x1080@60.05,1920x480,1.5
            monitor=DP-1,1920x1200@59.95,0x0,1.0
          '';
        };

        hydenix.hm.shell.zsh.enable = lib.mkForce false;
        hydenix.hm.shell.fish.enable = lib.mkForce true;

        frostbite = {
          browser = {
            librewolf.enable = true;
          };
          programs = {
            git = {
              enable = true;
              userName = "Tahlon Brahic";
              userEmail = "tbrahic@selecttechservices.com";
            };
            gpg.enable = false;
            obsidian.enable = true;
            vesktop.enable = false;
          };
          utils.cli.enable = false;

          security.keepassxc.enable = true;
        };
      };
    };
  };
}
