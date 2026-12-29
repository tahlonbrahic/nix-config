{ config, pkgs, inputs, lib, modulesPath, self, ... }:

let
  mySddmTheme = pkgs.sddm-astronaut.override {
    embeddedTheme = "japanese_aesthetic";
  };
in
{
  boot = {
    initrd = {
      availableKernelModules = [ "ahci" "nvme" "sd_mod" "usbhid" "xhci_pci" ];
      kernelModules = [];
    };

    kernel.sysctl = {
      "kernel.nmi_watchdog" = 1;

      # The Magic SysRq key is a key combo that allows users connected to the
      # system console of a Linux kernel to perform some low-level commands.
      "kernel.sysrq" = 1;

      "net.core.default_qdisc" = "cake";
      "net.ipv4.conf.all.accept_redirects" = 0;
      "net.ipv4.conf.all.accept_source_route" = 0;
      "net.ipv4.conf.all.rp_filter" = 1;
      "net.ipv4.conf.all.secure_redirects" = 0;
      "net.ipv4.conf.all.send_redirects" = 0;
      "net.ipv4.conf.default.accept_redirects" = 0;
      "net.ipv4.conf.default.rp_filter" = 1;
      "net.ipv4.conf.default.secure_redirects" = 0;
      "net.ipv4.conf.default.send_redirects" = 0;
      "net.ipv4.icmp_ignore_bogus_error_responses" = 1;
      "net.ipv4.tcp_congestion_control" = "bbr";
      "net.ipv4.tcp_fastopen" = 3;
      "net.ipv4.tcp_rfc1337" = 1;
      "net.ipv4.tcp_syncookies" = 1;
      "net.ipv6.conf.all.accept_redirects" = 0;
      "net.ipv6.conf.all.accept_source_route" = 0;
      "net.ipv6.conf.default.accept_redirects" = 0;

      # To hide any kernel messages from the console
      # "kernel.printk" = "3 3 3 3";

      # Only swap when absolutely necessary
      "vm.swappiness" = "1";
    };

    kernelModules = [ "kvm-amd" ];

    loader = {
      efi.canTouchEfiVariables = true;

      systemd-boot = {
        configurationLimit = 10;    # keeps /boot from filling up
        enable = true;
        memtest86.enable = true;
      };
    };
  };

  console.keyMap = "us";

  environment = {
    defaultPackages = lib.mkForce [];
    enableAllTerminfo = true;

    etc = {
      "pkcs11/modules/opensc-pkgs11".text = ''
        module: ${pkgs.opensc}/lib/opensc-pkcs11.so
      '';
    };

    homeBinInPath = true;
    pathsToLink = [ "/share/applications" "/share/xdg-desktop-portal" ];
    stub-ld.enable = true;

    systemPackages = with pkgs; [
      #aseprite
      arduino-cli
      arduino-ide
      artix-games-launcher
      audacity
      betaflight-configurator
      blender
      bolt-launcher
      bottles
      boxxy
      brightnessctl
      btop
      btrfs-assistant
      ccid
      chromium
      cliphist
      comma
      corectrl
      cura-appimage
      digital
      discord
      distrobox
      dive
      docker-compose
      exfat
      freecad
      gimp-with-plugins
      grim
      heroic
      hyprpicker
      hyprshutdown
      hyprsunset
      kicad
      kitty
      lact
      librecad
      libreoffice
      lm_sensors
      (lutris.override {
       extraPkgs = pkgs: [
         gamemode
       ];
      })
      lynis
      mangohud
      mission-planner
      monero-gui
      musescore
      mySddmTheme
      ntfs3g
      openlinkhub
      opensc
      pamixer
      pavucontrol
      pciutils
      pcsc-tools
      pdfstudio2024
      playerctl
      prismlauncher
      protonplus
      protontricks
      protonup-ng
      reaper
      retroarch-full
      rsync
      runelite
      satisfactorymodmanager
      simulide
      slurp
      sops
      steam-rom-manager
      steam-run
      steam-tui
      steamcmd
      steamtinkerlaunch
      swappy
      tor-browser
      traceroute
      usbutils
      via
      vim
      vscodium
      wl-clipboard
      xmrig
    ];

    variables = {
      EDITOR = "vim";
      LANG = "en_US.UTF-8";
      LC_ALL = "en_US.UTF-8";
      PAGER = "less";
      SOPS_AGE_KEY_FILE = "/home/tahlon/.config/sops/age/keys.txt";
    };
  };

  fileSystems = {
    "/" = {
      device = "/dev/disk/by-uuid/918fcf3c-bbf2-48a9-a37d-43e7cdbd50d5";
      fsType = "btrfs";
    };

    "/boot" = {
      device = "/dev/disk/by-uuid/AB50-4F62";
      fsType = "vfat";
      options = [ "fmask=0077" "dmask=0077" ];
    };

    "/home" = {
      device = "/dev/disk/by-uuid/918fcf3c-bbf2-48a9-a37d-43e7cdbd50d5";
      fsType = "btrfs";
      options = [ "subvol=home" ];
    };

    "/nix" = {
      device = "/dev/disk/by-uuid/918fcf3c-bbf2-48a9-a37d-43e7cdbd50d5";
      fsType = "btrfs";
      options = [ "subvol=nix" ];
    };

    # "/persist" =
    #  { device = "/dev/disk/by-uuid/918fcf3c-bbf2-48a9-a37d-43e7cdbd50d5";
    #     fsType = "btrfs";
    #     options = [ "subvol=persist" ];
    #   };
    # "/games" =
    #  { device = "/dev/disk/by-uuid/918fcf3c-bbf2-48a9-a37d-43e7cdbd50d5";
    #     fsType = "btrfs";
    #     options = [ "subvol=games" ];
    #   };
  };

  hardware = {
    bluetooth.enable = true;

    cpu = {
      amd = {
        sev.enable = true;
        updateMicrocode = true;
      };

      x86 = {
        msr.enable = true;
      };
    };

    deviceTree.enable = true;
    enableAllFirmware = true;
    enableAllHardware = true;
    graphics.enable = true;

    keyboard.qmk = {
      enable = true;
      keychronSupport = true;
    };

    ksm.enable = true;
    mcelog.enable = true;

    nvidia = {
      modesetting.enable = true;
      nvidiaSettings = true;
      open = false;
    };

    rasdaemon = {
      enable = true;
    };

    uinput.enable = true;
    xone.enable = true;
  };

  home-manager = {
    useGlobalPkgs = true;

    users.tahlon = {
      editorconfig.enable = true;
      home.stateVersion = "26.11";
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

    useUserPackages = true;
  };

  i18n = {
    defaultLocale = "en_US.UTF-8";

    inputMethod = {
      ibus.engines = with pkgs.ibus-engines; [ mozc pinyin uniemoji ];
      type = "ibus";
    };

    supportedLocales = [ "all" "ja_JP.UTF-8" "zh_CN.UTF-8" "zh_TW.UTF-8" ];
  };

  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  # location.provider = "geoclue2";

  networking = {
    firewall = {
      enable = true;
    };

    hostName = "athena";
    networkmanager.enable = true;
  };

  nix = {
    channel.enable = false;

    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
      persistent = true;          # catches up if the PC was off
      randomizedDelaySec = "30min";
    };

    settings = {
      accept-flake-config = false;
      auto-optimise-store = true;
      experimental-features = [ "flakes" "nix-command" ];
      trusted-users = [ "@wheel" ];
      use-xdg-base-directories = true;
    };
  };

  nixpkgs = {
    config.allowUnfree = true;
    hostPlatform = "x86_64-linux";
  };

  programs = {
    coolercontrol.enable = true;
    dconf.enable = true;

    firefox = {
      enable = true;

      policies = {
        SecurityDevices = {
          Add = { "CAC card" = "/run/current-system/sw/lib/opensc-pkcs11.so"; };
        };
      };
    };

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

    git = {
      enable = true;
      lfs.enable = true;
    };

    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };

    gpu-screen-recorder.enable = true;
    hyprland.enable = true;

    kdeconnect = {
      enable = true;
    };

    obs-studio.enable = true;

    opengamepadui = {
      enable = true;
    };

    steam = {
      enable = true;
      gamescopeSession.enable = true;
      protontricks.enable = true;
    };

    tmux = {
      enable = true;
      keyMode = "vi";
      secureSocket = true;
    };

    virt-manager.enable = true;

    wireshark = {
      dumpcap.enable = true;
      enable = true;
      usbmon.enable = true;
    };
  };

  # qt

  security = {
    audit.enable = true;
    auditd.enable = true;
    polkit.enable = true;
    rtkit.enable = true;

    sudo = {
      # enable = false;
      execWheelOnly = true;

      # wheelNeedsPassword = true;
      # execWheelOnly = true;
      # extraConfig =
      #   lib.strings.concatLines
      #   [
      #     ''Defaults lecture = never''
      #     ''recovery ALL=(ALL:ALL) NOPASSWD:ALL''
      #   ];
    };

    # run0 = {
    #  enable = true;
    #  enableSudoAlias = true;
    #  wheelNeedsPassword = true;
    # };

    tpm2 = {
      enable = true;
    };
  };

  services = {
    borgbackup = {
      jobs = {
        home = {
          compression = "lz4";

          encryption = {
            mode = "repokey-blake2";
            passCommand = "cat ${config.sops.secrets."services/borg_backup/password".path}";
          };

          environment = { BORG_RSH = "ssh -p 23 -i /root/.ssh/id_ed25519_borg -oKexAlgorithms=+diffie-hellman-group14-sha1"; };

          exclude = [
            "/home/.snapshots"
            "/home/tahlon/.cache"
            "/home/tahlon/.local/share/Steam"
            "/home/tahlon/.local/share/Trash"
            "/home/tahlon/Games"
          ];

          paths = [ "/etc/nixos" "/home" ];
          persistentTimer = true;
          prune.keep = { daily = 7; monthly = 6; weekly = 4; };
          repo = "ssh://u524569-sub1@u524569-sub1.your-storagebox.de:23/./backups/athena";
          startAt = "daily";
        };
      };
    };

    clamav = {
      daemon.enable = true;
      updater.enable = true;
    };

    dbus = {
      apparmor = "disabled";
      enable = true;
      implementation = "broker";
    };

    displayManager = {
      defaultSession = "hyprland";

      sddm = {
        enable = true;
        enableHidpi = true;

        extraPackages = with pkgs; [
          kdePackages.qtmultimedia
          kdePackages.qtsvg
          kdePackages.qtvirtualkeyboard
          mySddmTheme
        ];

        package = pkgs.kdePackages.sddm;
        settings.Theme.CursorTheme = "Bibata-Modern-Classic";
        theme = "${mySddmTheme}/share/sddm/themes/sddm-astronaut-theme";
        wayland.enable = true;
      };
    };

    earlyoom = {
      enable = true;
      enableNotifications = true;
    };

    flatpak.enable = true;
    gvfs.enable = true;

    hardware = {
      openrgb = {
        enable = true;
        motherboard = "amd";
      };
    };

    irqbalance.enable = true;
    libinput.enable = true;
    openssh.enable = true;
    pcscd.enable = true;

    pipewire = {
      alsa = {
        enable = true;
        support32Bit = true;
      };

      enable = true;
      jack.enable = true;
      pulse.enable = true;
      wireplumber.enable = true;
    };

    pulseaudio.enable = false;
    resolved.enable = true;

    snapper = {
      configs.home = {
        ALLOW_USERS = [ "tahlon" ];
        SUBVOLUME = "/home";
        TIMELINE_CLEANUP = true;
        TIMELINE_CREATE = true;
        TIMELINE_LIMIT_DAILY = "7";
        TIMELINE_LIMIT_HOURLY = "6";
        TIMELINE_LIMIT_MONTHLY = "2";
        TIMELINE_LIMIT_WEEKLY = "2";
        TIMELINE_LIMIT_YEARLY = "0";
      };
    };

    # tcsd.enable = true;

    tumbler.enable = true;

    udev = {
      enable = true;

      packages = [(pkgs.writeTextDir "lib/udev/rules.d/70-stm32-dfu.rules" ''
      # DFU (Internal bootloader for STM32 and AT32 MCUs)
      SUBSYSTEM=="usb", ATTRS{idVendor}=="2e3c", ATTRS{idProduct}=="df11", TAG+="uaccess"
      SUBSYSTEM=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="df11", TAG+="uaccess" '')];
    };

    upower.enable = true;
    userborn.enable = true;

    xserver = {
      videoDrivers = [ "nvidia" ];

      xkb = {
        layout = "us";
        variant = "";
      };
    };
  };

  sops = {
    age.keyFile = "/home/tahlon/.config/sops/age/keys.txt";
    defaultSopsFile = "${self.outPath}/.secrets.yaml";
    defaultSopsFormat = "yaml";

    secrets = {
      "services/borg_backup/password" = {};
    };
  };

  stylix = {
    base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-hard.yaml";

    cursor = {
      name = "Bibata-Modern-Classic";
      package = pkgs.bibata-cursors;
      size = 24;
    };

    enable = true;

    fonts = {
      emoji = {
        name = "Noto Color Emoji";
        package = pkgs.noto-fonts-color-emoji;
      };

      monospace = {
        name = "JetBrainsMono Nerd Font";
        package = pkgs.nerd-fonts.jetbrains-mono;
      };

      sansSerif = {
        name = "Inter";
        package = pkgs.inter;
      };

      serif = {
        name = "Inter";
        package = pkgs.inter;
      };

      sizes = {
        applications = 11;
        desktop = 11;
        popups = 11;
        terminal = 12;
      };
    };

    icons = {
      dark = "Gruvbox-Plus-Dark";
      enable = true;
      package = pkgs.gruvbox-plus-icons;
    };

    image = pkgs.fetchurl {
      hash = "sha256-j8ETdwDeQDDR3OJJXAY6qv+Kp/ptj0qnEy68McpmUxk=";
      url = "https://github.com/yukazakiri/themed-wallpapers/blob/master/gruvbox/wallhaven-rqod21.png?raw=true";
    };

    opacity = {
      applications = 0.94;
      terminal = 0.90;
    };
  };

  system = {
    stateVersion = "26.05";
  };

  systemd = {
    tmpfiles = {
      rules = [
        "d /var/lib/sops-nix 0700 root root -"
      ];
    };

    user.services.hyprpolkitagent = {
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
  };

  time.timeZone = "America/New_York";

  users.users.tahlon = {
    description = "Tahlon Brahic";
    extraGroups = [ "dialout" "gamemode" "libvirtd" "netadmin" "network" "networkmanager" "podman" "seat" "video" "wheel" "wireshark" ];
    isNormalUser = true;

    packages = with pkgs; [
      tree
    ];
  };

  virtualisation = {
    libvirtd = {
      enable = true;
      qemu.runAsRoot = true;
    };

    podman = {
      autoPrune.enable = true;
      defaultNetwork.settings.dns_enabled = true;
      dockerCompat = true;
      dockerSocket.enable = true;
      enable = true;

      # networkSocket.openFirewall = lib.mkIf config.firewall.enable;
    };

    spiceUSBRedirection.enable = true;

    # Only applies to `nixos-rebuild build-vm`
    vmVariant = {
      environment.sessionVariables = lib.mkVMOverride {
        WLR_NO_HARDWARE_CURSORS = "1";
        WLR_RENDERER_ALLOW_SOFTWARE = "1";
      };

      virtualisation = {
        cores = 6;
        graphics = true;
        memorySize = 8192;

        qemu.options = [
          "-device virtio-vga-gl"
          "-display gtk,gl=on"
          "-device usb-ehci"
          "-device usb-tablet"
        ];
      };
    };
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
