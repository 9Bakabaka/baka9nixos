{ ... }: {
  imports = [
    ./hardware-configuration.nix
    ./oracle.nix
    ../../modules/services/vaultwarden.nix
    ../../modules/services/cloudflared.nix
    ../../modules/services/technitium.nix
    ../../modules/boinc.nix    
  ];

  # Workaround for https://github.com/NixOS/nix/issues/8502

  boot.tmp.cleanOnBoot = true;
  zramSwap.enable = true;
  networking.hostName = "instance-20261123-0319";
  networking.domain = "";
  services.openssh.enable = true;
  users.users.root.openssh.authorizedKeys.keys = [''ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQCqBFXe8a57GkDkw7gr0qDO/Vylf8HaaBqcMfq8rev69zE3LG4QmJuyqQkZIMrn+QWHhrvEJu74lFxvwcv+pPSlqBZI9D5WvgNQ5dApjgznXI0Gxim8oVRx8gZ9GM/w66FMJMlcexSPn7LWDgEpN14WOirfc3kNa9Sw5/rkUC5Is9QoPGIByIPf3WV8BkIdbrFPqNfERq7/QGwEcKMy6wkJ4bb1/duzlk6ZVH8eCwg7+8fZzpMmTTCHqaOaLX7DqMghUBPcXWICwj8QlIikM+xDw6xNkTgcQXuH9is+1cZrhXuwpXdwztqDCvotp7GTJtF5TySkvLap05Y2UunVNQyOH71NMmf32qGE5g5bApGbAYk52D8AGsM9LEXYFPnpTPICGwF3Mz4SjVMwg25CRyz1Ocsq65Uj2IaGFTvpz0FsmrTckjzyUcfuJqaq/54N89dCi0ngx03VAXqpmh+9MmeEc35w9m0EF8iPA4LK6VNBH/VckKdp75tRYMIbsHxMrmU= qilunuobakabaka9@gmail.com'' ];
  system.stateVersion = "26.05";
  
}
