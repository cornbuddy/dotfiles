# Homelab-specific settings.
{...}: {
  boot.loader = {
    systemd-boot = {
      enable = true;
      configurationLimit = 5;
    };
    efi.canTouchEfiVariables = true;
  };

  # Homelab is a stationary machine; do not suspend on the power key.
  services.logind.settings.Login.HandlePowerKey = "ignore";
}
