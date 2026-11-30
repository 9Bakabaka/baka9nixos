{ pkgs, ... }:

{
  systemd.services.cloudflared = {
    description = "Cloudflare Tunnel";

    wantedBy = [ "multi-user.target" ];
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];

    serviceConfig = {
      DynamicUser = true;

      LoadCredential =
        "tunnel-token:/var/lib/secrets/cloudflared.token";

      ExecStart = "${pkgs.cloudflared}/bin/cloudflared tunnel --no-autoupdate run --token-file %d/tunnel-token";

      Restart = "always";
      RestartSec = "5s";

      NoNewPrivileges = true;
      ProtectSystem = "strict";
      ProtectHome = true;
      PrivateTmp = true;
    };
  };
}
