{ pkgs, ... }:

{
  imports = [
    ./hardware.nix
    ./gitit.nix
    ./home.nix
    ../../modules/nixos
    ../../modules/nixos/virtualisation.nix
  ];

  services = {
    beesd = {
      filesystems.root = {
        spec = "LABEL=root";
        hashTableSizeMB = 2048;
        verbosity = "crit";
      };
    };
  };

  services.snapper = {
      snapshotInterval = "hourly";
      cleanupInterval = "1d";

      configs = {
        home = {
          SUBVOLUME = "/home";
          FSTYPE = "btrfs";
          ALLOW_USERS = [ "tahlon" ];
          SYNC_ACL = true;

          TIMELINE_CREATE = true;
          TIMELINE_CLEANUP = true;

          TIMELINE_MIN_AGE = 1800;
          TIMELINE_LIMIT_HOURLY = 5;
          TIMELINE_LIMIT_DAILY = 7;
          TIMELINE_LIMIT_WEEKLY = 2;
          TIMELINE_LIMIT_MONTHLY = 1;
          TIMELINE_LIMIT_YEARLY = 0;

          SPACE_LIMIT = 0.2;
          FREE_LIMIT = 0.15;
        };
      };
  };

  networking.hostName = "shilo";

  time.timeZone = "America/New_York";

  system.stateVersion = "26.05";

  virtualisation = {
    oci-containers = {
      containers = {
        "arch" = {
          autoStart = false;
          extraOptions = [ "-dt" ];
          hostname = "shilo-arch";
          image = "docker.io/library/archlinux";
          privileged = true;
          workdir = "/home/tahlon";
          volumes = [ "/home/tahlon:/home/tahlon" ];
          #cmd = [ "yes" ];
        };
      };
    };
  };
  
  systemd = {
    network = {
      enable = false;

      wait-online = {
        enable = false;
      };

      links = {
        "30-dock" = {
          matchConfig = {
            MACAddress = "e8:cf:83:d9:34:27";
          };

          linkConfig = {
            Name = "dock-enp0";
          };
        };

        "30-anker" = {
          matchConfig.MACAddress = "6c:6e:07:21:75:fe";
          linkConfig = {
            Description = "Anker dock";
            Name = "anker";

          };
        };

        "30-usbc" = {
          matchConfig = {
            MACAddress = "00:e0:4c:68:68:70";
          };

          linkConfig = {
            Name = "usbc";
          };
        };
      };
    };

    nspawn = {
      "shilo-debian" = {
         enable = true;

         execConfig = {

         };

         filesConfig = {

         };

         networkConfig = {
           VirtualEthernet = "no";
         };
      };
    };

    tmpfiles = {
      rules = [
        "d /var/lib/btrbk 0755 root root"
      ];
    };
  };


  environment.systemPackages = with pkgs; [
      gitit
      alsa-utils
      alsa-ucm-conf
      pipewire
      wireplumber
      parallel
      jq
      killall
      gnumake
      fzf
      gawk
      ntfs3g
      exfat
      pavucontrol
      pamixer
      playerctl
      vim
      git
      gitit
      virt-manager
      qemu_kvm
      qemu
      vlc
      freecad
      kicad
      minicom
      super-slicer
      vatprism
      chromium
      iwgtk
      openscad
      prusa-slicer
      xxd
      btrfs-assistant
      #snapper-gui
      obsidian
      boxxy
    ];
}
