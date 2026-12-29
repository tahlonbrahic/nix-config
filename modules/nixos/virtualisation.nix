{ lib, pkgs, ... }:

{
  virtualisation = {
    libvirtd = {
      enable = true;
      qemu.runAsRoot = true;
      qemu.swtpm.enable = true;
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

  programs.virt-manager.enable = true;

  environment.systemPackages = with pkgs; [
    distrobox
    dive
    docker-compose
    qemu
    qemu_kvm
    virt-manager
  ];
}

