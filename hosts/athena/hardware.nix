{ modulesPath, pkgs, ... }:

{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  boot = {
    initrd = {
      availableKernelModules = [ "ahci" "nvme" "sd_mod" "usbhid" "xhci_pci" ];
      kernelModules = [];
    };

    kernel.sysctl."kernel.nmi_watchdog" = 1;

    kernelModules = [ "kvm-amd" ];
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
  };

  nixpkgs.hostPlatform = "x86_64-linux";

  environment.systemPackages = with pkgs; [
    corectrl
    lact
    openlinkhub
    via
    xmrig
  ];

  programs.coolercontrol.enable = true;

  services = {
    hardware = {
      openrgb = {
        enable = true;
        motherboard = "amd";
      };
    };

    xserver.videoDrivers = [ "nvidia" ];

    udev = {
      enable = true;

      packages = [(pkgs.writeTextDir "lib/udev/rules.d/70-stm32-dfu.rules" ''
      # DFU (Internal bootloader for STM32 and AT32 MCUs)
      SUBSYSTEM=="usb", ATTRS{idVendor}=="2e3c", ATTRS{idProduct}=="df11", TAG+="uaccess"
      SUBSYSTEM=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="df11", TAG+="uaccess" '')];
    };
  };
}

