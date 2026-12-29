{ pkgs, ... }:

{
  security.rtkit.enable = true;

  environment.systemPackages = with pkgs; [
      alsa-utils
      alsa-ucm-conf
      pipewire
      wireplumber
      pavucontrol
      pamixer
      playerctl
  ];

  services = {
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
  };
}

