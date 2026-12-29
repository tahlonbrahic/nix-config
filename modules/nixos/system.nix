{ lib, pkgs, config, self, ... }:

{
  boot = {
    kernel.sysctl = {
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

    loader = {
      efi.canTouchEfiVariables = true;

      systemd-boot = {
        configurationLimit = 10;    # keeps /boot from filling up
        enable = true;
        memtest86.enable = true;
      };
    };
  };

  environment = {
    defaultPackages = lib.mkForce [];
    enableAllTerminfo = true;

    homeBinInPath = true;

    stub-ld.enable = true;

    systemPackages = with pkgs; [
      boxxy
      btop
      btrfs-assistant
      comma
      exfat
      lm_sensors
      lynis
      ntfs3g
      pciutils
      rsync
      sops
      traceroute
      usbutils
      vim
      ];

    variables = {
      EDITOR = "vim";
      PAGER = "less";
      SOPS_AGE_KEY_FILE = "/home/tahlon/.config/sops/age/keys.txt";
    };
  };

  networking = {
    firewall = {
      enable = true;
    };

    networkmanager.enable = true;
  };

  programs = {
    git = {
      enable = true;
      lfs.enable = true;
    };

    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };

    tmux = {
      enable = true;
      keyMode = "vi";
      secureSocket = true;
    };
  };

  security = {
    audit.enable = true;
    auditd.enable = true;
    polkit.enable = true;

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

    rtkit.enable = true;

    tpm2 = {
      enable = true;
    };
  };

  services = {
    clamav = {
      daemon.enable = true;
      updater.enable = true;
    };

    dbus = {
      apparmor = "disabled";
      enable = true;
      implementation = "broker";
    };

    earlyoom = {
      enable = true;
      enableNotifications = true;
    };

    irqbalance.enable = true;

    openssh.enable = true;

    resolved.enable = true;

    userborn.enable = true;
  };

  sops = {
    age.keyFile = "/home/tahlon/.config/sops/age/keys.txt";
    defaultSopsFile = "${self.outPath}/.secrets.yaml";
    defaultSopsFormat = "yaml";
  };

  systemd = {
    tmpfiles = {
      rules = [
        "d /var/lib/sops-nix 0700 root root -"
      ];
    };
  };
}

