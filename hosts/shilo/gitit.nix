{ pkgs, ...}: {
    users.users.gitit = {
      group = "gitit";
      description = "Gitit user";
      createHome = false;
      isSystemUser = true;
    };

    users.groups.gitit = { };

    systemd.tmpfiles.rules = [ "d '/var/lib/gitit' - gitit gitit - -" ];

    systemd.services.gitit = {
      description = "Wiki using happstack, git or darcs, and pandoc";
      after = [ "network.target" ];
      wantedBy = [ "multi-user.target" ];
      path = [ pkgs.git ];

      serviceConfig = {
        User = "gitit";
        Group = "gitit";
        WorkingDirectory = "/var/lib/gitit";
        ExecStart = ''
          ${pkgs.gitit}/bin/gitit \
            --port=9080 \
            --listen=0.0.0.0
        '';
      };
    };
  }
