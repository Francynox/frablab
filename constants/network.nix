{
  domain = "home.arpa";
  dhcpDomain = "dhcp.home.arpa";
  ns = "mimir.service.home.arpa.";
  adminEmail = "admin@home.arpa";
  dns = {
    ipv4 = [ "10.0.80.10" ];
    ipv6 = [ "fda3:92e6:15c2:80::10" ];
  };

  subnets = {
    main = {
      id = 10;
      cidr = "10.0.10.0/24";
      cidr6 = "fda3:92e6:15c2:10::/64";
      gateway = {
        ipv4 = "10.0.10.1";
        ipv6LinkLocal = "fe80::10:1";
      };
      dhcp = {
        start = "10.0.10.100";
        end = "10.0.10.249";
      };

      hosts = {
        gateway-master = {
          ipv4 = "10.0.10.2";
          ipv6 = "fda3:92e6:15c2:10::2";
        };
        gateway-slave = {
          ipv4 = "10.0.10.3";
          ipv6 = "fda3:92e6:15c2:10::3";
        };
      };
    };

    iot = {
      id = 20;
      cidr = "10.0.20.0/24";
      cidr6 = "fda3:92e6:15c2:20::/64";
      gateway = {
        ipv4 = "10.0.20.1";
        ipv6LinkLocal = "fe80::20:1";
      };
      dhcp = {
        start = "10.0.20.100";
        end = "10.0.20.249";
      };

      hosts = {
        gateway-master = {
          ipv4 = "10.0.20.2";
          ipv6 = "fda3:92e6:15c2:20::2";
        };
        gateway-slave = {
          ipv4 = "10.0.20.3";
          ipv6 = "fda3:92e6:15c2:20::3";
        };
      };
    };

    guest = {
      id = 30;
      cidr = "10.0.30.0/24";
      cidr6 = "fda3:92e6:15c2:30::/64";
      gateway = {
        ipv4 = "10.0.30.1";
        ipv6LinkLocal = "fe80::30:1";
      };
      dhcp = {
        start = "10.0.30.100";
        end = "10.0.30.249";
        validLifetime = 3600;
      };

      hosts = {
        gateway-master = {
          ipv4 = "10.0.30.2";
          ipv6 = "fda3:92e6:15c2:30::2";
        };
        gateway-slave = {
          ipv4 = "10.0.30.3";
          ipv6 = "fda3:92e6:15c2:30::3";
        };
      };
    };

    dmz = {
      id = 70;
      cidr = "10.0.70.0/24";
      cidr6 = "fda3:92e6:15c2:70::/64";
      gateway = {
        ipv4 = "10.0.70.1";
        ipv6LinkLocal = "fe80::70:1";
      };
      dhcp = {
        start = "10.0.70.100";
        end = "10.0.70.249";
      };

      hosts = {
        gateway-master = {
          ipv4 = "10.0.70.2";
          ipv6 = "fda3:92e6:15c2:70::2";
        };
        gateway-slave = {
          ipv4 = "10.0.70.3";
          ipv6 = "fda3:92e6:15c2:70::3";
        };
      };
    };

    service = {
      id = 80;
      cidr = "10.0.80.0/24";
      cidr6 = "fda3:92e6:15c2:80::/64";
      gateway = {
        ipv4 = "10.0.80.1";
        ipv6LinkLocal = "fe80::80:1";
      };
      dhcp = {
        start = "10.0.80.100";
        end = "10.0.80.249";
      };

      hosts = {
        gateway-master = {
          ipv4 = "10.0.80.2";
          ipv6 = "fda3:92e6:15c2:80::2";
        };
        gateway-slave = {
          ipv4 = "10.0.80.3";
          ipv6 = "fda3:92e6:15c2:80::3";
        };
        bifrost = {
          ipv4 = "10.0.80.10";
          ipv6 = "fda3:92e6:15c2:80::10";
        };
        mimir = {
          ipv4 = "10.0.80.11";
          ipv6 = "fda3:92e6:15c2:80::11";
        };
        sparkyfitness = {
          ipv4 = "10.0.80.50";
          ipv6 = "fda3:92e6:15c2:80::50";
        };
      };
    };

    mgmt = {
      id = 90;
      cidr = "10.0.90.0/24";
      cidr6 = "fda3:92e6:15c2:90::/64";
      gateway = {
        ipv4 = "10.0.90.1";
        ipv6LinkLocal = "fe80::90:1";
      };
      dhcp = {
        start = "10.0.90.100";
        end = "10.0.90.249";
      };

      hosts = {
        gateway-master = {
          ipv4 = "10.0.90.2";
          ipv6 = "fda3:92e6:15c2:90::2";
        };
        gateway-slave = {
          ipv4 = "10.0.90.3";
          ipv6 = "fda3:92e6:15c2:90::3";
        };
        mikrotik-switch = {
          ipv4 = "10.0.90.10";
          ipv6 = "fda3:92e6:15c2:90::10";
        };
        zyxel-studio = {
          ipv4 = "10.0.90.11";
          ipv6 = "fda3:92e6:15c2:90::11";
        };
        zyxel-sala = {
          ipv4 = "10.0.90.12";
          ipv6 = "fda3:92e6:15c2:90::12";
        };
        proxmox = {
          ipv4 = "10.0.90.20";
          ipv6 = "fda3:92e6:15c2:90::20";
        };
        nixos-dev = {
          ipv4 = "10.0.90.40";
          ipv6 = "fda3:92e6:15c2:90::40";
        };
      };
    };

    pppoe = {
      id = 100;
      cidr = "10.0.100.0/29";
      gateway = {
        ipv4 = "10.0.100.6";
        ipv6LinkLocal = "fe80::100";
        name = "pppoe";
      };

      hosts = {
        gateway-master = "10.0.100.2";
        gateway-slave = "10.0.100.3";
      };
    };
  };
}
