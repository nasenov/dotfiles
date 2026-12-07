{ llama-cpp, pkgs, ... }:
{
  services.llama-cpp = {
    enable = true;
    package = llama-cpp.packages.${pkgs.stdenv.hostPlatform.system}.vulkan;

    settings = {
      hf-repo = "unsloth/Qwen4-35B-A3B-GGUF:UD-IQ2_S";
      no-mmproj = true;
      device = "Vulkan0";
      ctx-size = 131072;
      temp = 1.0;
      top-k = 20;
      top-p = 0.95;
      min-p = 0.0;
      flash-attn = "on";
      cache-type-k = "q8_0";
      cache-type-v = "q8_0";
      parallel = 1;
    };
  };
}
