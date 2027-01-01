{
  config,
  ...
}:
{
  virtualisation.quadlet.containers.immich-memories-gpu-worker = {
    autoStart = false;

    unitConfig = {
      Description = "Immich Memories GPU Worker";
      Wants = [ "network-online.target" ];
      After = [ "network-online.target" ];
    };

    containerConfig = {
      name = "immich-memories-gpu-worker";
      image = "ghcr.io/sam-dumont/immich-memories/inference:1.2.1-cuda";
      exec = "python -m immich_memories_inference.gpu_worker";
      devices = [ "nvidia.com/gpu=all" ];
      securityLabelDisable = true;
      userns = "keep-id:uid=1000,gid=1000";
      publishPorts = [ "8092:8092" ];
      environmentFiles = [ config.sops.secrets."immich-memories/env".path ];

      environments = {
        IMMICH_MEMORIES_INFERENCE_HOST = "0.0.0.0";
        IMMICH_MEMORIES_INFERENCE_CACHE_DIR = "/cache";
        IMMICH_MEMORIES_RENDER_WORKER_DIRECTORY = "/app/output/render-worker";
        NVIDIA_DRIVER_CAPABILITIES = "compute,video,utility,graphics";
        NVIDIA_VISIBLE_DEVICES = "all";
        IMMICH_MEMORIES_RENDER_WORKER_IMMICH_URL = config.custom.secrets.plaintext.immich.url;
      };

      volumes = [
        "%C/immich-memories-gpu-worker/cache:/cache"
        "%C/immich-memories-gpu-worker/scratch:/app/output"
      ];
    };

    serviceConfig = {
      CacheDirectory = [
        "immich-memories-gpu-worker/cache"
        "immich-memories-gpu-worker/scratch"
      ];
      Restart = "always";
      TimeoutStartSec = "300";
    };
  };
}
