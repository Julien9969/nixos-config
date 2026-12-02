{ config, lib, secrets, ... }:
let
  mkVirtualHost = import ../../lib/mk-virtualhost;
  cfg = config.services.myServices.couchdb;
  hostName = "notes.${secrets.main_domain}";
in
{
  options.services.myServices.couchdb = {
    enable = lib.mkEnableOption "CouchDB";

    enableProxy = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Enable the HTTPS reverse proxy for CouchDB";
    };
  };

  config = lib.mkIf cfg.enable {
    services.couchdb = {
      enable = true;
      bindAddress = "127.0.0.1";
      port = 5984;
      adminUser = "admin";
      extraConfigFiles = [ config.sops.secrets.couchdb_admins.path ];
      extraConfig = {
        couchdb = {
          single_node = "true";
          max_document_size = "50000000";
        };
        chttpd = {
          require_valid_user = "true";
          max_http_request_size = "4294967296";
          enable_cors = "true";
        };
        chttpd_auth = {
          require_valid_user = "true";
          authentication_redirect = "/_utils/session.html";
        };
        httpd."WWW-Authenticate" = ''Basic realm="couchdb"'';
        cors = {
          origins = "app://obsidian.md,capacitor://localhost,http://localhost";
          credentials = "true";
          headers = "accept, authorization, content-type, origin, referer";
          methods = "GET, PUT, POST, HEAD, DELETE";
          max_age = "3600";
        };
      };
    };

    services.nginx.virtualHosts.${hostName} = lib.mkIf cfg.enableProxy (mkVirtualHost {
      forceSSL = true;
      useACMEHost = secrets.main_domain;
      locations."/" = {
        proxyPass = "http://127.0.0.1:5984";
        extraConfig = ''
          client_max_body_size 0;
          proxy_buffering off;
          proxy_request_buffering off;
          proxy_read_timeout 3600s;
        '';
      };
    });

  };
}
