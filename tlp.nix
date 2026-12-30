{ config, pkgs, ... }: {
  services = {
    # Avoid conflicts with TLP's power management
    power-profiles-daemon.enable = false;
    thermald.enable = true;

    tlp = {
      enable = true;
      settings = {
        # Dual-battery charge thresholds (T480 discharges BAT1 first, charges BAT0 first)
        START_CHARGE_THRESH_BAT0 = 78;
        STOP_CHARGE_THRESH_BAT0 = 80;
        START_CHARGE_THRESH_BAT1 = 78;
        STOP_CHARGE_THRESH_BAT1 = 80;

        # CPU scaling & energy policy
        CPU_SCALING_GOVERNOR_ON_AC = "powersave";
        CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
        CPU_ENERGY_PERF_POLICY_ON_AC = "balance_power";
        CPU_ENERGY_PERF_POLICY_ON_BAT = "power";
        CPU_MAX_PERF_ON_AC = 70;
        CPU_MAX_PERF_ON_BAT = 30;

        # PCIe, Wi-Fi, and runtime power management
        PCIE_ASPM_ON_BAT = "powersupersave";
        WIFI_PWR_ON_AC = "off";
        WIFI_PWR_ON_BAT = "on";
        RUNTIME_PM_ON_AC = "on";
        RUNTIME_PM_ON_BAT = "on";
      };
    };
  };
}
