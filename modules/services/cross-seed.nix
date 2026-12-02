{ pkgs, unstable-pkgs, ... }:
let
  crossSeedSettings = pkgs.writeText "cross-seed-settings.json" "{}";
in
{
  services.cross-seed = {
    enable = true;
    package = unstable-pkgs.cross-seed;
    user = "servarr";
    group = "media";
    configDir = "/var/lib/my-config/cross-seed";
    settingsFile = "/var/lib/my-config/cross-seed/settings.json";
    useGenConfigDefaults = true;
    settings = {
      action = "inject";
      host = "127.0.0.1";
      linkDirs = [ "/media/DSK/mediaserver-data/torrents/cross-seed-links" ];
      linkType = "symlink";
    };
  };

  systemd.tmpfiles.rules = [
    "C /var/lib/my-config/cross-seed/settings.json 0600 servarr media - ${crossSeedSettings}"
    "d /media/DSK/mediaserver-data/torrents/cross-seed-links 0775 servarr media - -"
  ];

  systemd.services.cross-seed = {
    wants = [ "qbittorrent.service" "prowlarr.service" ];
    after = [ "qbittorrent.service" "prowlarr.service" ];
    serviceConfig.ReadWritePaths = [
      "/media/DSK/mediaserver-data/torrents/cross-seed-links"
    ];
  };
}
