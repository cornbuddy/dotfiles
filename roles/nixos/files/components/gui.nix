{pkgs, ...}: {
  # ui
  hardware.graphics.enable = true;
  programs.niri.enable = true;
  environment.systemPackages = with pkgs; [
    tuigreet
    alacritty
    firefox-bin
    telegram-desktop
    pavucontrol
    veila
  ];

  # screen lock
  security.polkit.enable = true;
  security.pam.services.veila = {};

  # audio
  security.rtkit.enable = true;
  services.power-profiles-daemon.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # display manager
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --asterisks --remember --remember-user-session --time --background matrix --cmd niri-session";
        user = "greeter";
      };
    };
  };
  # hide kernel messages to print nice tui
  boot.kernelParams = ["quiet" "loglevel=3"];
}
