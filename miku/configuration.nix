{ config, pkgs, ... }:

{
  imports =
    [
      # Include the results of the hardware scan.
      ./hardware-configuration.nix

      # Shared config of all machines
      /data/nixos/share/common.nix

      # Machines that have a desktop env
      /data/nixos/share/desktop.nix
    ];

  # x86-64 machine
  nixpkgs.hostPlatform = "x86_64-linux";

  # our hostname
  networking.hostName = "miku";

  # hostid, important for ZFS pool
  networking.hostId = "4d00f481";

  # EurKey layout
  services.xserver.xkb.layout = "eu";

  # try local AI stuff
  services.llama-cpp = {
    enable = true;
    package = pkgs.llama-cpp-vulkan;

    # Takes care of downloading if model not present
    settings.models-preset = (pkgs.formats.ini { }).generate "models-preset.ini" {
      # Requires 8GB VRAM
      "LFM2.5-8B-A1B" = {
        # Extract from the model URL on HuggingFace
        hf-repo = "unsloth/LFM2.5-8B-A1B-GGUF";

        # Click on a quantization (e.g Q4_K_M) on HuggingFace to see the file name
        hf-file = "LFM2.5-8B-A1B-UD-Q4_K_XL.gguf";

        # Display name on llama UI
        alias = "unsloth/LFM2.5-8B-A1B-GGUF";

        # Optimization parameters
        temp = "0.2";
        repeat-penalty = "1.05";
        top-k = "80";
      };
      # Requires 56GB VRAM
      "Qwen3-Coder-Next" = {
        # Extract from the model URL on HuggingFace
        hf-repo = "unsloth/Qwen3-Coder-Next-GGUF";

        # Click on a quantization (e.g Q4_K_M) on HuggingFace to see the file name
        hf-file = "Qwen3-Coder-Next-UD-Q4_K_XL.gguf";

        # Display name on llama UI
        alias = "unsloth/Qwen3-Coder-Next";  # display name

        # Optimization parameters
        temp = "1.0";
        top-p = "0.95";
        top-k = "40";
      };
    };
  };

  # local Vaultwarden
  services.vaultwarden.enable = true;

  # keep some stuff persistent for the services
  environment.persistence."/nix/persistent" = {
    directories = [
      # llama & Co. storage
      { directory = "/var/cache/private"; mode = "0700"; }
      { directory = "/var/lib/private"; mode = "0700"; }

      # local Vaultwarden instance
      { directory = "/var/lib/vaultwarden"; mode = "0700"; user = "vaultwarden"; }
    ];
  };
}
