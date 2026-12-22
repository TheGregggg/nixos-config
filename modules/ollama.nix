{pkgs, ...}: {
  nix.settings = {
    substituters = ["https://cache.nixos-cuda.org"];
    trusted-public-keys = ["cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="];
  };

  services.ollama = {
    enable = true;

    # NVIDIA CUDA-enabled Ollama.
    package = pkgs.ollama-cuda;

    host = "10.69.0.152";
    port = 11434;

    openFirewall = true;

    # Inference tuning.
    environmentVariables = {
      OLLAMA_CONTEXT_LENGTH = "16384";

      # One coding agent at a time.
      OLLAMA_NUM_PARALLEL = "1";
      OLLAMA_MAX_LOADED_MODELS = "1";

      # Reduce memory used by the KV cache.
      OLLAMA_FLASH_ATTENTION = "1";
      OLLAMA_KV_CACHE_TYPE = "q8_0";

      # Keep inference local.
      OLLAMA_NO_CLOUD = "1";

      # Avoid unloading the model between coding sessions.
      OLLAMA_KEEP_ALIVE = "24h";
    };
  };
}
