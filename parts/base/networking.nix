{
  flake.nixosModules.base-networking =
    { config, lib, ... }:
    {
      networking = {
        domain = lib.mkDefault "home.arpa";
        search = lib.mkDefault [ "home.arpa" ];
        networkmanager.enable = false;
        useNetworkd = true;
        useDHCP = false;
        useHostResolvConf = false;
      };

      services.resolved.settings.Resolve = {
        # Keep search/routing domains per-link so the Global scope (which has no
        # DNS servers when using networkd) does not hijack local queries via FallbackDNS.
        Domains = lib.mkDefault [ ];
        FallbackDNS = lib.mkDefault [ ];
      };

      systemd.network = {
        enable = true;
        networks."80-container-dhcp" = {
          matchConfig.Name = [
            "eth*"
            "en*"
          ];
          domains = config.networking.search;
          networkConfig.DHCP = "yes";
        };
      };
    };
}
