{
  services.vaultwarden = {
    enable = true;

    environmentFile = "/var/lib/secrets/vaultwarden.env";

    config = {
      # Network
      ROCKET_ADDRESS = "127.0.0.1";
      ROCKET_PORT = 8080;

      # Cloudflare Tunnel
      IP_HEADER = "CF-Connecting-IP";
      IP_HEADER_TRUSTED_PROXIES = "127.0.0.1,::1";

      # Security
      SIGNUPS_ALLOWED = false;
      PASSWORD_HINTS_ALLOWED = false;
      SHOW_PASSWORD_HINT = false;
      HTTP_REQUEST_BLOCK_NON_GLOBAL_IPS = true;
      WEB_VAULT_ENABLED=false;
      SENDS_ALLOWED=false;
      
      # SMTP security
      SMTP_ACCEPT_INVALID_CERTS = false;
      SMTP_ACCEPT_INVALID_HOSTNAMES = false;
    };

    backupDir = "/var/backups/vaultwarden";
  };
}
