{ modulesPath, pkgs, ... }:

{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  boot.loader.systemd-boot.enable = true; boot.loader.efi.canTouchEfiVariables = true;
  boot.initrd.luks.devices."luks-fe0d3142-cce0-44d2-90ca-3524d8a79698".device = "/dev/disk/by-uuid/fe0d3142-cce0-44d2-90ca-3524d8a79698";

  boot = {
    initrd = {
      availableKernelModules = [ "xhci_pci" "nvme" "usbhid" "usb_storage" "sd_mod" "rtsx_pci_sdmmc" ];
      kernelModules = [];
    };

    kernel.sysctl."kernel.nmi_watchdog" = 1;

    kernelModules = [ "dell-smbios-wmi" "kvm-intel" ];
  };

  fileSystems."/" =
    { device = "/dev/mapper/luks-3a8fe484-9204-4cf4-86ec-3d7868225acf";
      fsType = "btrfs";
    };
    
  boot.initrd.luks.devices."luks-3a8fe484-9204-4cf4-86ec-3d7868225acf".device = "/dev/disk/by-uuid/3a8fe484-9204-4cf4-86ec-3d7868225acf";
  
  fileSystems."/home" =
    { device = "/dev/mapper/luks-3a8fe484-9204-4cf4-86ec-3d7868225acf";
      fsType = "btrfs";
      options = [ "subvol=home" ];
    };
    
  fileSystems."/nix" =
    { device = "/dev/mapper/luks-3a8fe484-9204-4cf4-86ec-3d7868225acf";
      fsType = "btrfs";
      options = [ "subvol=nix" ];
    };
    
  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/0A69-0D4C";
      fsType = "vfat";
      options = [ "fmask=0077" "dmask=0077" ];
    };
    
  fileSystems."/mnt/padlock_tahlon" =
    { device = "/dev/disk/by-uuid/0C91F2CC2A58C642";
      fsType = "ntfs";
      options = [
        "nofail"
        "x-systemd.automount"
      ];
    };
    
  swapDevices =
    [ { device = "/dev/mapper/luks-fe0d3142-cce0-44d2-90ca-3524d8a79698"; }
    ];
    
  hardware = {
    bluetooth.enable = true;

    cpu.intel.updateMicrocode = true;

    deviceTree.enable = true;
    enableAllFirmware = true;
    enableAllHardware = true;
    graphics.enable = true;


    ksm.enable = true;
    mcelog.enable = true;

    rasdaemon = {
      enable = true;
    };

    uinput.enable = true;
  };

  nixpkgs.hostPlatform = "x86_64-linux";


  services = {
    udev = {
      enable = true;

      packages = [(pkgs.writeTextDir "lib/udev/rules.d/70-stm32-dfu.rules" ''
      # DFU (Internal bootloader for STM32 and AT32 MCUs)
      SUBSYSTEM=="usb", ATTRS{idVendor}=="2e3c", ATTRS{idProduct}=="df11", TAG+="uaccess"
      SUBSYSTEM=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="df11", TAG+="uaccess" '')];
    };
  };
}

