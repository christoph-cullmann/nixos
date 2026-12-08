{ config, lib, pkgs, ... }:
{
  # try local AI stuff
  # see https://wiki.nixos.org/wiki/Llama-cpp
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

        # larger context
        ctx-size = "131072";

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

        # larger context
        ctx-size = "262144";

        # Optimization parameters
        temp = "1.0";
        top-p = "0.95";
        top-k = "40";
      };

      # Latest Qwen :)
      "Qwen4-35B-A3B" = {
        # Extract from the model URL on HuggingFace
        hf-repo = "unsloth/Qwen4-35B-A3B-GGUF";

        # Click on a quantization (e.g Q4_K_M) on HuggingFace to see the file name
        hf-file = "UD-Q4_K_XL/Qwen4-35B-A3B-UD-Q4_K_XL-00001-of-00002.gguf";

        # Display name on llama UI
        alias = "unsloth/Qwen4-35B-A3B";  # display name

        # larger context
        ctx-size = "1048576";

        # Optimization parameters
        temp = "1.0";
        top-p = "0.95";
        top-k = "20";
      };
    };
  };
}
