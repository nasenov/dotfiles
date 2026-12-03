{ pkgs, ... }:
{
  services.llama-cpp = {
    enable = true;
    package = pkgs.llama-cpp-rocm;

    settings = {
      hf-repo = "unsloth/Qwen3.6-35B-A3B-GGUF:UD-Q4_K_XL";
      no-mmproj = true;
      ctx-size = 131072;
      flash-attn = "on";
      cache-type-k = "q8_0";
      cache-type-v = "q8_0";
      parallel = 1;
    };
  };
}
