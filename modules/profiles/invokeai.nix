{ ... }:

let
  dataDir = "/home/goshva/InvokeAI";
in
{
  systemd.tmpfiles.rules = [
    "d ${dataDir} 0755 goshva users -"
  ];

  virtualisation.oci-containers.containers.invokeai = {
    image = "ghcr.io/invoke-ai/invokeai:main-rocm";
    autoStart = false; # holds VRAM; start it when you want it

    # Localhost only, never reachable from the LAN or Netbird
    ports = [ "127.0.0.1:9090:9090" ];

    volumes = [ "${dataDir}:/invokeai" ];

    environment = {
      INVOKEAI_ROOT = "/invokeai";
      CONTAINER_UID = "1000";
      HSA_OVERRIDE_GFX_VERSION = "10.3.0";
    };

    extraOptions = [
      "--device=/dev/kfd"
      "--device=/dev/dri"
      "--group-add=video"
    ];
  };
}