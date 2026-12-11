
{ config, pkgs, lib, ... }:

{

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };


  boot.initrd.kernelModules = [ "amdgpu" ];
  services.xserver.videoDrivers = [ "amdgpu" ]; 
  environment.systemPackages = with pkgs; [
    rocmPackages.rocm-smi
    rocmPackages.rocminfo
    nvtopPackages.amd   # GPU monitor
    ollama-rocm         # CLI built with ROCm support
  ];

  # --- Ollama --------------------------------------------------------------
  services.ollama = {
    enable = true;

    # NixOS 25.05+ / unstable: select the ROCm build via the package.
    package = pkgs.ollama-rocm;

    # On older NixOS (24.11), replace the line above with:
    # acceleration = "rocm";

    # The 7900 GRE is gfx1100, which ROCm supports natively,
    # so no HSA_OVERRIDE_GFX_VERSION is needed.
    # Only if the GPU is not detected, try:
    # rocmOverrideGfx = "11.0.0";

    host = "127.0.0.1";   # use "0.0.0.0" to expose it on your network
    port = 11434;

    # Models are downloaded automatically after the service starts
    # (needs NixOS 24.11+ / unstable)
    loadModels = [
      "mistral:7b"           # 7B, ~4 GB
      "qwen2.5-coder:7b"  # code model (chat/edit)
      "qwen2.5-coder:1.5b" # fast model for inline autocomplete
    ];

    environmentVariables = {
      OLLAMA_KEEP_ALIVE = "30m";   # keep model in VRAM between requests
      OLLAMA_FLASH_ATTENTION = "1";
      OLLAMA_MAX_LOADED_MODELS = "2";
    };
  };

  # --- Optional: web UI ----------------------------------------------------
  # services.open-webui = {
  #   enable = true;
  #   port = 8080;
  #   environment = {
  #     OLLAMA_API_BASE_URL = "http://127.0.0.1:11434";
  #     WEBUI_AUTH = "False";
  #   };
  # };

  # Only needed if you want to reach Ollama from other machines
  # networking.firewall.allowedTCPPorts = [ 11434 ];
}
