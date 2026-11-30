{ pkgs, ... }:

{
  users.groups.technitium = {};

  users.users.technitium = {
    isSystemUser = true;
    group = "technitium";
  };
    networking.firewall.allowedTCPPorts = [ 53 ];
    networking.firewall.allowedUDPPorts = [ 53 ];
    systemd.services.technitium-dns-server = {
    description = "Technitium DNS Server";

    wantedBy = [ "multi-user.target" ];
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];

    preStart = ''
      mkdir -p /var/log/technitium/dns
    '';

    serviceConfig = {
      User = "technitium";
      Group = "technitium";

      StateDirectory = "technitium";
      StateDirectoryMode = "0700";
      LogsDirectory = "technitium";
      CacheDirectory = "technitium";

      WorkingDirectory = "/var/lib/technitium";

      ExecStart = "${pkgs.technitium-dns-server}/bin/technitium-dns-server /var/lib/technitium";

      Restart = "on-failure";
      RestartSec = "5s";
      KillSignal = "SIGINT";
      TimeoutStopSec = "30s";

      AmbientCapabilities = [
        "CAP_NET_BIND_SERVICE"
      ];

      CapabilityBoundingSet = [
        "CAP_NET_BIND_SERVICE"
      ];

      NoNewPrivileges = true;
      ProtectSystem = "strict";
      ProtectHome = true;
      ProtectKernelModules = true;
      ProtectKernelTunables = true;
      ProtectControlGroups = true;
      PrivateTmp = true;
      PrivateDevices = true;
    };
  };
}
