{ lib, pkgs, config, self, ... }:

{
  boot = {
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

