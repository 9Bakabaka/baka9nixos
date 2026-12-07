{ config, pkgs, lib, ... }:

let
  dataDir = config.services.boinc.dataDir;

  globalPrefs = pkgs.writeText "boinc-global-prefs.xml" ''
    <global_preferences>
      <run_if_user_active>1</run_if_user_active>
      <max_ncpus_pct>50</max_ncpus_pct>
      <cpu_usage_limit>100</cpu_usage_limit>
      <ram_max_used_busy_pct>60</ram_max_used_busy_pct>
      <ram_max_used_idle_pct>60</ram_max_used_idle_pct>
      <work_buf_min_days>0.1</work_buf_min_days>
      <work_buf_additional_days>0</work_buf_additional_days>
    </global_preferences>
  '';
in
{
  services.boinc = {
    enable = true;
    package = pkgs.boinc-headless;
    dataDir = "/var/lib/boinc";
    allowRemoteGuiRpc = false;
  };

  systemd.services.boinc = {
    preStart = ''
      ${pkgs.coreutils}/bin/install -m 0600 \
        ${globalPrefs} \
        "${dataDir}/global_prefs_override.xml"
    '';

    serviceConfig = {
      CPUQuota = "60%";
      CPUWeight = 10;
      Nice = lib.mkForce 19;

      MemoryHigh = "448M";
      MemoryMax = "576M";

      IOWeight = 10;
      IOSchedulingClass = "idle";

      Restart = "on-failure";
      RestartSec = "30s";
    };
  };
}
