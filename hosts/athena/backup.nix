{ config, ... }:

{
  services.borgbackup.jobs.home = {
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

  sops.secrets."services/borg_backup/password" = {};

  services.snapper = {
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
}

