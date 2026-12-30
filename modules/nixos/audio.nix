{ pkgs, ... }:

{
  # Grants pipewire and wireplumber real time thread priority
  security.rtkit.enable = true;

  environment.systemPackages = with pkgs; [
      alsa-utils
      alsa-ucm-conf
      pipewire
      pavucontrol
  ];

  # Route ALSA (including 32-bit for Wine/Steam) and PulseAudio apps through PipeWire,
  # with WirePlumber managing device routing.
  services = {
    pipewire = {
      alsa = {
        enable = true;
        support32Bit = true;
      };

      enable = true;
      pulse.enable = true;
      wireplumber.enable = true;
    };

    pulseaudio.enable = false; # Boooo pulseaudio
  };
}

