{
  ...
}:
{
  flake.nixosModules.llama-cpp = { pkgs, lib, ... }:
  let
    modelsIni = ./models-preset.ini;
    Llama = pkgs.llama-cpp-cuda.overrideAttrs (oldAttrs: {
      cmakeFlags = (oldAttrs.cmakeFlags or [ ]) ++ [
        "-DGGML_CUDA=ON"
        "-DGGML_NATIVE=ON"
        "-DCMAKE_CUDA_ARCHITECTURES=61"
        "-DGGML_CUDA_FORCE_MMQ=ON"
        "-DGGML_CUDA_FA_ALL_QUANTS=ON"
      ];
    });
  in
  {
    services.llama-cpp = {
      enable = true;
      package = Llama;
      settings = {
        models-preset = "${modelsIni}";
        host = "0.0.0.0";
        port = 8080;
        jinja = true;
        api-key = "$LLAMA_API_KEY";
        flash-attn = "on";
        no-warmup = true;
        ctx-size = 16384;
        temp = 0.6;
        repeat-penalty = 1.00;
        reasoning = "off";
        log-verbosity = 5;
        # verbose = true; # Sets Verbosity To Infinity.
        # log-format = "text";
        # ctx-size = 12288;
        # ctx-size = 65536;
      };
    };
    systemd.services.llama-cpp = {
      wantedBy = lib.mkForce [ ];
      # requires = [ "litellm.service" ];
      environment = {
        GGML_CUDA_DISABLE_GRAPHS = "1";
      };
      serviceConfig = {
        EnvironmentFile = "/run/secrets/rendered/SECRETS.env";
      };
    };
    environment.systemPackages = [ Llama ];
  };
  flake.homeModules.agents = { config, ... }:
  {
    xdg.configFile = {
      "opencode/opencode.json".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/System/Systemd/Services/AI/agents/opencode-config.jsonc";
      "goose/config.yaml".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/System/Systemd/Services/AI/agents/goose-config.yaml";
    };
  };
}
