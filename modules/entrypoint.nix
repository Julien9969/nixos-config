{ config, lib, secrets, ... }:
{
  imports = [
    ./services/docker
    ./services/openssh.nix
    ./services/jellyfin.nix
    ./services/servarr
    ./services/seerr
    ./services/cross-seed.nix
    ./services/couchdb.nix
    ./services/reverse-proxy.nix
    ./services/cockpit.nix
    ./services/qbittorrent-vpn.nix
    # ./services/zipline.nix
    # ./services/minecraft-neoforge.nix
    ./services/restic.nix
    ./services/immich.nix
    # ./services/netdata.nix
    # ./services/glances.nix
    ./services/paperless.nix
    ./services/trilium.nix
    ./services/beszel.nix
    ./services/licence-server

    ./services/global-scripts.nix
    # ./services/dashy.nix
    # ./services/corsica.nix
    # ./services/tailscale.nix
  ];

  # # TODO remove logs after dev
  config.services.myServices.enableCockpit = builtins.trace secrets false;

  # config.services.minecraft-neoforge.enable = false;

  config.services.myServices.jellyfin = {
    enable = true;
    enableProxy = true;
  };

  config.services.myServices.beszel = {
    enable = true;
    enableSmartmon = true;
    enableProxy = true;
  };

  config.services.myServices.qbittorrent-vpn = {
    enable = true;
    enableVpn = true;
    enableProxy = true;
    enablePortForwarding = false;
  };

  config.services.myServices.servarr = {
    enableSonarr = true;
    enableRadarr = true;
    enableProwlarr = true;
    enableProxy = true;
  };

  # config.services.myServices.flaresolverr.enable = false;

  config.services.myServices.wizarr = {
    enable = true;
    enableProxy = true;
  };

  # config.services.myServices.dash = {
  #   enable = false;
  #   enableProxy = true;
  # };

  config.services.myServices.seerr = {
    enable = true;
    enableProxy = true;
  };

  config.services.myServices.filebrowser-quantum = {
    enable = true;
    enableProxy = true;
  };

  config.services.myServices.fankarr = {
    enable = true;
    enableProxy = true;
  };

  config.services.myServices.immich = {
    enable = true;
    enableProxy = true;
  };

  # config.services.myServices.omniTools = {
  #   enable = true;
  #   enableProxy = true;
  # };

  # config.services.myServices.crafty = {
  #   enable = true;
  #   enableProxy = true;
  # };
  # config.services.myServices.playit.enable = true;

  config.services.myServices.paperless = {
    enable = true;
    enableProxy = true;
    enableTika = true;
  };

  config.services.myServices.trilium = {
    enable = true;
    enableProxy = true;
  };

  config.services.myServices.couchdb = {
    enable = false;
    enableProxy = false;
  };

  config.services.myServices.restic-backup.enable-config = true;
  config.services.myServices.restic-backup.enable-data = true;

  # config.services.myServices.enableZipline = false;

  # config.services.myServices.tailscale = {
  #   enable = true;
  # };

  config.services.myServices.licence-server = {
    enable = true;
    trustProxy = true;
    enableProxy = true;
  };

  # config.services.myServices.corsica = {
  #   enable = true;
  #   enableProxy = true;
  # };
}
