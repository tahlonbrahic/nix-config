{ config, pkgs, inputs, lib, modulesPath, self, ... }:

let
  mySddmTheme = pkgs.sddm-astronaut.override {
    embeddedTheme = "japanese_aesthetic";
  };
in
{

  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  boot = {

    initrd = {
      availableKernelModules = [ "nvme" "xhci_pci" "ahci" "usbhid" "sd_mod" ];
      kernelModules = [];
    };

    kernel.sysctl = {
      # The Magic SysRq key is a key combo that allows users connected to the
      # system console of a Linux kernel to perform some low-level commands.
      "kernel.sysrq" = 1;

      "kernel.nmi_watchdog" = 1;

      # To hide any kernel messages from the console
      # "kernel.printk" = "3 3 3 3";

      # Only swap when absolutely necessary
      "vm.swappiness" = "1";

      "net.ipv4.icmp_ignore_bogus_error_responses" = 1;
      "net.ipv4.conf.default.rp_filter" = 1;
      "net.ipv4.conf.all.rp_filter" = 1;
      "net.ipv4.conf.all.accept_source_route" = 0;
      "net.ipv6.conf.all.accept_source_route" = 0;
      "net.ipv4.conf.all.send_redirects" = 0;
      "net.ipv4.conf.default.send_redirects" = 0;
      "net.ipv4.conf.all.accept_redirects" = 0;
      "net.ipv4.conf.default.accept_redirects" = 0;
      "net.ipv4.conf.all.secure_redirects" = 0;
      "net.ipv4.conf.default.secure_redirects" = 0;
      "net.ipv6.conf.all.accept_redirects" = 0;
      "net.ipv6.conf.default.accept_redirects" = 0;
      "net.ipv4.tcp_syncookies" = 1;
      "net.ipv4.tcp_rfc1337" = 1;
      "net.ipv4.tcp_fastopen" = 3;
      "net.ipv4.tcp_congestion_control" = "bbr";
      "net.core.default_qdisc" = "cake";
    };

    kernelModules = [ "kvm-amd" ];

    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot = {
        enable = true;
        memtest86.enable = true;
        configurationLimit = 10;    # keeps /boot from filling up
      };
    };
  };

  console.keyMap = "us";

  fileSystems = {
    "/" =
      { device = "/dev/disk/by-uuid/918fcf3c-bbf2-48a9-a37d-43e7cdbd50d5";
        fsType = "btrfs";
      };

    "/home" =
      { device = "/dev/disk/by-uuid/918fcf3c-bbf2-48a9-a37d-43e7cdbd50d5";
        fsType = "btrfs";
        options = [ "subvol=home" ];
      };

    "/nix" =
      { device = "/dev/disk/by-uuid/918fcf3c-bbf2-48a9-a37d-43e7cdbd50d5";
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

    "/boot" =
      { device = "/dev/disk/by-uuid/AB50-4F62";
        fsType = "vfat";
        options = [ "fmask=0077" "dmask=0077" ];
      };
  };

  environment = {
    defaultPackages = lib.mkForce [];

    enableAllTerminfo = true;

    etc = {
      "pkcs11/modules/opensc-pkgs11".text = ''
        module: ${pkgs.opensc}/lib/opensc-pkcs11.so
      '';
    };

    homeBinInPath = true;

    stub-ld.enable = true;

    systemPackages = with pkgs; [
      #aseprite
      arduino-cli
      arduino-ide
      artix-games-launcher
      audacity
      betaflight-configurator
      blender
      bottles
      bolt-launcher
      boxxy
      btrfs-assistant
      ccid
      chromium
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
      heroic
      kicad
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
      ntfs3g
      openlinkhub
      opensc
      pciutils
      pcsc-tools
      pdfstudio2024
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
      sops
      steamcmd
      steamtinkerlaunch
      steam-rom-manager
      steam-run
      steam-tui
      tor-browser
      traceroute
      usbutils
      via
      vim
      vscodium
      wl-clipboard
      xmrig

      # Hyprland session
      mySddmTheme
      hyprshutdown
      hyprsunset
      hyprpicker
      pavucontrol
      swappy
      grim
      slurp
      cliphist
      brightnessctl
      playerctl
      pamixer
      btop
      kitty
    ];

    variables = {
      EDITOR = "vim";
      PAGER = "less";
      LANG = "en_US.UTF-8";
      LC_ALL = "en_US.UTF-8";
      SOPS_AGE_KEY_FILE = "/home/tahlon/.config/sops/age/keys.txt";
    };

    pathsToLink = [ "/share/applications" "/share/xdg-desktop-portal" ];

  };


  hardware = {
    enableAllFirmware = true;
    enableAllHardware = true;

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

    graphics.enable = true;

    nvidia = {
      modesetting.enable = true;
      open = false;
      nvidiaSettings = true;
    };


    keyboard.qmk = {
      enable = true;
      keychronSupport = true;
    };

    ksm.enable = true;

    mcelog.enable = true;

    rasdaemon = {
      enable = true;
    };
 
    uinput.enable = true;

    xone.enable = true;
  };

  i18n = {
    defaultLocale = "en_US.UTF-8";
    supportedLocales = ["ja_JP.UTF-8" "zh_CN.UTF-8" "zh_TW.UTF-8" "all"];
    inputMethod = {
      type = "ibus";
      ibus.engines = with pkgs.ibus-engines; [mozc pinyin uniemoji];
    };
  };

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
      use-xdg-base-directories = true;
      auto-optimise-store = true;
      experimental-features = [ "nix-command" "flakes" ];
      trusted-users = [ "@wheel" ];
    };
  };

  nixpkgs = {
    config.allowUnfree = true;
    hostPlatform = "x86_64-linux";
  };

  programs = {
    dconf.enable = true;
    coolercontrol.enable = true;
    hyprland.enable = true;
    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };
    firefox = {

      enable = true;
      policies = {
        SecurityDevices = {
          Add = {"CAC card" = "/run/current-system/sw/lib/opensc-pkcs11.so"; };
        };
      };
    };

    gamemode = {
      enable = true;
      enableRenice = true;
      settings = {
        general = {
          softrealtime = "auto";
          renice = 15;
        };
        gpu = {
          apply_gpu_optimizations = "accept-responsibility";
          gpu_device = 0;
        };
      };
    };

    gamescope = {
      enable = true;
      capSysNice = true;
    };

    git = {
      enable = true;
      lfs.enable = true;
    };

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
      secureSocket = true;
      keyMode = "vi";
    };

    virt-manager.enable = true;
 
    wireshark = {
      enable = true;
      dumpcap.enable = true;
      usbmon.enable = true;
    };
  };

  # qt

  security = {
    audit.enable = true;
    auditd.enable = true;

    polkit.enable = true;
    rtkit.enable = true;

    # run0 = {
    #  enable = true;
    #  enableSudoAlias = true;
    #  wheelNeedsPassword = true;
    # };

    tpm2 = {
      enable = true;
    };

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
  };

  services = {
    borgbackup = {
      jobs = {
        home = {
          paths = [ "/home" "/etc/nixos" ];
          exclude = [
            "/home/.snapshots"
            "/home/tahlon/.local/share/Steam"
            "/home/tahlon/Games"
            "/home/tahlon/.cache"
            "/home/tahlon/.local/share/Trash"
          ];
          compression = "lz4";
          environment = { 
            BORG_RSH = "ssh -p 23 -i /root/.ssh/id_ed25519_borg -oKexAlgorithms=+diffie-hellman-group14-sha1";
          };
          encryption = {
            passCommand = "cat ${config.sops.secrets."services/borg_backup/password".path}";
            mode = "repokey-blake2";
          };
          repo = "ssh://u524569-sub1@u524569-sub1.your-storagebox.de:23/./backups/athena";
          startAt = "daily";
          persistentTimer = true;
          prune.keep = { daily = 7; weekly = 4; monthly = 6; };
        };
      };
    };

    clamav = {
      daemon.enable = true;
      updater.enable = true;
    };

    dbus = {
      enable = true;
      implementation = "broker";
      apparmor = "disabled";
    };

    flatpak.enable = true;

    displayManager = {
      defaultSession = "hyprland";
      sddm = {
        enable = true;
        package = pkgs.kdePackages.sddm;
        enableHidpi = true;
        wayland.enable = true;
        settings.Theme.CursorTheme = "Bibata-Modern-Classic";
        theme = "${mySddmTheme}/share/sddm/themes/sddm-astronaut-theme";
        extraPackages = with pkgs; [
          mySddmTheme
          kdePackages.qtmultimedia
          kdePackages.qtsvg
          kdePackages.qtvirtualkeyboard
        ];
      };
    };

    earlyoom = {
      enable = true;
      enableNotifications = true;
    };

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

    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };

      pulse.enable = true;
      wireplumber.enable = true;
      jack.enable = true;
    };

    snapper = {
      configs.home = {
        SUBVOLUME = "/home";
        ALLOW_USERS = [ "tahlon" ];
        TIMELINE_CREATE = true;
        TIMELINE_CLEANUP = true;
        TIMELINE_LIMIT_HOURLY = "6";
        TIMELINE_LIMIT_DAILY = "7";
        TIMELINE_LIMIT_WEEKLY = "2";
        TIMELINE_LIMIT_MONTHLY = "2";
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

    resolved.enable = true;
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

  system = {
    stateVersion = "26.05";
  };

  time.timeZone = "America/New_York";

  users.users.tahlon = {
    isNormalUser = true;
    description = "Tahlon Brahic";
    extraGroups = [ "wheel" "seat" "video" "libvirtd" "netadmin" "network" "networkmanager" "wireshark" "dialout" "gamemode" "podman" ];
    packages = with pkgs; [
      tree
    ];
  };

  systemd = {
    tmpfiles = {
      rules = [
        "d /var/lib/sops-nix 0700 root root -"
      ];
    };

    user.services.hyprpolkitagent = {
      description = "Hyprpolkitagent - Polkit authentication agent";
      wantedBy = [ "graphical-session.target" ];
      wants = [ "graphical-session.target" ];
      after = [ "graphical-session.target" ];
      # Plasma has its own agent, so only start this one under Hyprland
      unitConfig.ConditionEnvironment = "XDG_CURRENT_DESKTOP=Hyprland";
      serviceConfig = {
        Type = "simple";
        ExecStart = "${pkgs.hyprpolkitagent}/libexec/hyprpolkitagent";
        Restart = "on-failure";
        RestartSec = 1;
        TimeoutStopSec = 10;
      };
    };
  };

  sops = {
    defaultSopsFile = "${self.outPath}/.secrets.yaml";
    defaultSopsFormat = "yaml";
    age.keyFile = "/home/tahlon/.config/sops/age/keys.txt";
    secrets = {
      "services/borg_backup/password" = {};
    };
  };

  virtualisation = {
    libvirtd = {
      enable = true;
      qemu.runAsRoot = true;
    };

    podman = {
      autoPrune.enable = true;
      enable = true;
      defaultNetwork.settings.dns_enabled = true;
      dockerCompat = true;
      dockerSocket.enable = true;
      # networkSocket.openFirewall = lib.mkIf config.firewall.enable;
    };

    spiceUSBRedirection.enable = true;

    # Only applies to `nixos-rebuild build-vm`
    vmVariant = {
      virtualisation = {
        memorySize = 8192;
        cores = 6;
        graphics = true;
        qemu.options = [
          "-device virtio-vga-gl"
          "-display gtk,gl=on"
          "-device usb-ehci"
          "-device usb-tablet"
        ];
      };

      environment.sessionVariables = lib.mkVMOverride {
        WLR_NO_HARDWARE_CURSORS = "1";
        WLR_RENDERER_ALLOW_SOFTWARE = "1";
      };
    };
  };

  stylix = {
    enable = true;
    base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-hard.yaml";
    image = pkgs.fetchurl {
      url = "https://github.com/yukazakiri/themed-wallpapers/blob/master/gruvbox/wallhaven-rqod21.png?raw=true";
      hash = "sha256-j8ETdwDeQDDR3OJJXAY6qv+Kp/ptj0qnEy68McpmUxk=";
    };
    cursor = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
      size = 24;
    };
    fonts = {
      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";
      };
      sansSerif = {
        package = pkgs.inter;
        name = "Inter";
      };
      serif = {
        package = pkgs.inter;
        name = "Inter";
      };
      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };
      sizes = {
        applications = 11;
        terminal = 12;
        desktop = 11;
        popups = 11;
      };
    };
    icons = {
      enable = true;
      package = pkgs.gruvbox-plus-icons;
      dark = "Gruvbox-Plus-Dark";
    };
    opacity = {
      applications = 0.94;
      terminal = 0.90;
    };
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;

    users.tahlon = {
      imports = [ inputs.noctalia.homeModules.default ];

      editorconfig.enable = true;
      home.stateVersion = "26.11";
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
          systemd.enable = true;

          settings = {
            wallpaper = {
              enabled = true;
              default.path = "${config.stylix.image}";
            };
          };
        };
      };

      wayland.windowManager.hyprland = {
        enable = true;
        # use the packages from programs.hyprland above
        package = null;
        portalPackage = null;
        configType = "lua";
        extraConfig = builtins.readFile ./hyprland.lua;
      };
    };
  };

  xdg = {
    portal = {
      enable = true;
      xdgOpenUsePortal = true;
      extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
      config.hyprland = {
        default = [ "hyprland" "gtk" ];
        "org.freedesktop.impl.portal.OpenURI" = "gtk";
        "org.freedesktop.impl.portal.FileChooser" = "gtk";
        "org.freedesktop.impl.portal.Print" = "gtk";
      };
    };
  };
}
