# Workstation-specific settings: NVIDIA/CUDA, Ollama and its bootloader.
{
  config,
  pkgs,
  ...
}: {
  nix.settings.substituters = ["https://cache.nixos-cuda.org"];
  nix.settings.trusted-public-keys = ["cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="];

  services.ollama = {
    enable = true;
    package = pkgs.ollama-cuda;
    # Context length tuned for Qwen3.x models (8192 tokens balances quality/memory usage)
    environmentVariables = {
      OLLAMA_CONTEXT_LENGTH = "8192";
      # NVIDIA CUDA backend used by default via ollama-cuda package
      # Enable AMD iGPU as fallback only if NVIDIA detection fails
      OLLAMA_IGPU_ENABLE = "0";
    };
  };

  services.xserver.videoDrivers = ["nvidia"];
  hardware.nvidia = {
    modesetting.enable = true;
    open = true; # true for RTX 20-series / Turing or newer; false for older GPUs
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  boot.loader = {
    systemd-boot.enable = false;
    efi.canTouchEfiVariables = true;
    grub = {
      enable = true;
      device = "nodev";
      efiSupport = true;
      useOSProber = true; # Optional: mainly useful for detecting Windows
    };
  };
}
