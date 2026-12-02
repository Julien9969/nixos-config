{ config, lib, secrets, unstable-small-pkgs, ... }:
let
  mkVirtualHost = import ../../lib/mk-virtualhost;
  cfg = config.services.myServices.trilium;
  hostName = "trilium.${secrets.main_domain}";
in
{
  options.services.myServices.trilium = {
    enable = lib.mkEnableOption "Trilium";

    enableProxy = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Enable the HTTPS reverse proxy for Trilium";
    };
  };

  config = lib.mkIf cfg.enable {
    services.trilium-server = {
      enable = true;
      package = unstable-small-pkgs.trilium-server;
      host = "127.0.0.1";
      dataDir = "/var/lib/my-config/trilium";
      nginx = {
        enable = cfg.enableProxy;
        inherit hostName;
      };
    };

    services.nginx.virtualHosts.${hostName} = lib.mkIf cfg.enableProxy (mkVirtualHost {
      locations = { };
      forceSSL = true;
      useACMEHost = secrets.main_domain;
      blockCommonExploit = true;
    });
  };
}
