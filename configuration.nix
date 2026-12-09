{ pkgs, inputs, ... }:
{
  # Imports
  imports = [
    ./hardware-configuration.nix
  ];

  # Nix settings
  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ]; # Enable flakes
      auto-optimise-store = true;
      http-connections = 128;
      max-substitution-jobs = 128;
    };
  };

  # Bootloader
  boot.loader = {
    limine = {
      enable = true;
      package = pkgs.limine;
      efiSupport = true;
      extraConfig = "
        timeout: 5
        term_palette: 24273a;ed8796;a6da95;eed49f;8aadf4;f5bde6;8bd5ca;cad3f5
        term_palette_bright: 5b6078;ed8796;a6da95;eed49f;8aadf4;f5bde6;8bd5ca;cad3f5
        term_background: 6624273a
        term_foreground: cad3f5
        term_background_bright: 5b6078
        term_foreground_bright: cad3f5
        interface_branding_color: b7bdf8
        interface_help_color: b7bdf8
        interface_help_color_bright: b7bdf8
      ";
      style = {
        wallpapers = [ ./home-manager/configs/niri/wallpapers/wallhaven-45ydw7_1920x1080.png ];
      };
      maxGenerations = 10;
    };
    efi = {
      canTouchEfiVariables = true;
    };
  };

  # Kernel
  boot = {
    kernelModules = [
      "nft_queue"
      "nfnetlink_queue"
    ];
    kernelPackages = pkgs.linuxPackages_latest;
    kernelParams = [
      "quiet"
      "splash"
      "boot.shell_on_fail"
      "loglevel=3"
      "rd.systemd.show_status=false"
      "rd.udev.log_level=3"
      "udev.log_priority=3"
    ];
  };

  # Disk
  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.devmon.enable = true;
  fileSystems."/mnt/storage" = {
    device = "/dev/disk/by-uuid/74762bf2-2f76-47ef-a3f1-adc34549cced";
    fsType = "ext4";
    options = [
      "defaults"
      "nofail"
    ];
  };

  # Hardware
  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };
    amdgpu.initrd.enable = true; # Graphics
    keyboard.qmk = {
      enable = true;
      keychronSupport = true;
    }; # Keyboard
    bluetooth = {
      enable = true;
      powerOnBoot = true;
    };
    enableRedistributableFirmware = true; # Bluetooth
  };

  # Choose your locale
  i18n = {
    supportedLocales = [
      "ru_RU.UTF-8/UTF-8"
      "en_US.UTF-8/UTF-8"
    ];
    defaultLocale = "ru_RU.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "ru_RU.UTF-8";
      LC_IDENTIFICATION = "ru_RU.UTF-8";
      LC_MEASUREMENT = "ru_RU.UTF-8";
      LC_MONETARY = "ru_RU.UTF-8";
      LC_NAME = "en_US.UTF-8";
      LC_NUMERIC = "ru_RU.UTF-8";
      LC_PAPER = "ru_RU.UTF-8";
      LC_TELEPHONE = "ru_RU.UTF-8";
      LC_TIME = "ru_RU.UTF-8";
    };
  };

  # Select your time zone
  time.timeZone = "Asia/Yekaterinburg";

  # Polkit
  security.polkit.enable = true;

  # Network
  networking = {
    networkmanager.enable = true;
    hostName = "nixos";
    nameservers = [
      "1.1.1.1"
      "1.0.0.1"
    ]; # DNS servers
    firewall = {
      enable = false;
      allowedTCPPorts = [
        1111
      ];
      allowedUDPPorts = [
        1111
      ];
    }; # Firewall
    nftables.enable = true;
    enableIPv6 = false;
  };

  services.zapret2 = {
    enable = true;
    extraOptions = [
      "--debug"
      "--hostlist=/etc/nixos/home-manager/configs/hostlists/ipset-all.txt"
      "--hostlist=/etc/nixos/home-manager/configs/hostlists/ipset-exclude.txt"
      "--hostlist=/etc/nixos/home-manager/configs/hostlists/list-exclude.txt"
      "--hostlist=/etc/nixos/home-manager/configs/hostlists/list-general.txt"
      "--hostlist=/etc/nixos/home-manager/configs/hostlists/list-google.txt"

      "--new"
      ''--name="Quic"''
      "--filter-udp=443"
      "--payload=quic_initial"
      "--lua-desync=fake:blob=quic_google:repeats=6"

      "--new"
      ''--name="TLS"''
      "--filter-tcp=80,443"
      "--payload=tls_client_hello,http_req"
      "--out-range=-d8"
      "--lua-desync=multidisorder:pos=1,host+2,sld+2,sld+5,sniext+1,sniext+2,endhost-2:seqovl=1"
    ];
  };

  # NaiveProxy systemd service
  systemd.user.services.naive = {
    enable = true;
    after = [ "network.target" ];
    wantedBy = [ "default.target" ];
    description = "NaiveProxy";
    serviceConfig = {
      Type = "simple";
      ExecStart = "${
        pkgs.callPackage ./home-manager/custom-pkgs/naiveproxy.nix { }
      }/bin/naive /home/bopsifox/naiveproxy/config.json";
    };
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Console
  console = {
    enable = true;
    font = "${pkgs.terminus_font}/share/consolefonts/ter-v16n.psf.gz";
    packages = [ pkgs.terminus_font ];
    useXkbConfig = true;
  };

  # XKB settings
  services.xserver = {
    enable = true;
    xkb = {
      layout = "us,ru";
      variant = "";
      options = "grp:alt_shift_toggle";
    };
  };

  # Session variables
  environment.sessionVariables = {
    NH_OS_FLAKE = "/etc/nixos";
  };

  # Catppuccin
  catppuccin = {
    enable = true;
    autoEnable = false;
    flavor = "macchiato";
    accent = "lavender";
    tty.enable = true;
    sddm.enable = true;
  };

  # SDDM
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  # Fonts
  fonts = {
    enableDefaultPackages = true;
    packages = with pkgs; [
      nerd-fonts.fira-code
    ];
  };

  # D-Bus
  services.dbus = {
    enable = true;
    packages = [ pkgs.gcr_4 ];
  };

  # Docker
  virtualisation.docker.enable = true;

  # Audio
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
  };

  # User
  users.defaultUserShell = pkgs.zsh;
  users.users.bopsifox = {
    shell = pkgs.fish;
    isNormalUser = true;
    description = "bopsifox";
    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
      "input"
      "docker"
    ];
  };

  # Unfree packages
  nixpkgs.config.allowUnfree = true;

  # System packages
  environment.systemPackages = with pkgs; [
    limine-full
    cacert
  ];

  # Enable flatpak packages
  services.flatpak.enable = true;

  # Packages
  programs.niri = {
    enable = true;
    package = inputs.niri.packages.${pkgs.stdenv.hostPlatform.system}.default;
  };
  programs.xwayland.enable = true;
  programs.kdeconnect.enable = true;
  programs.zsh.enable = true;
  programs.fish.enable = true;
  programs.steam = {
    # I use "gamescope -W 1920 -H 1080 -f -b --force-grab-cursor --backend wayland -- %command%" steam launch arguments
    enable = true;
    gamescopeSession.enable = true;
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
  };
  programs.gamemode.enable = true;
  programs.gamescope.enable = true;
  programs.appimage.enable = true;
  programs.proxychains = {
    enable = true;
    proxyDNS = true;
    package = pkgs.proxychains-ng;
    proxies = {
      myproxy = {
        enable = true;
        type = "socks5";
        host = "127.0.0.1";
        port = 1080;
      };
    };
  };
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc.lib
      zlib
      fuse3
      alsa-lib
      icu
      libadwaita
      gtk4
      graphene
      libGLU
      libepoxy
      SDL2
      (pkgs.runCommand "steamrun-lib" { } "mkdir $out; ln -s ${pkgs.steam-run.fhsenv}/usr/lib64 $out/lib")
    ];
  };

  # System version
  system.stateVersion = "26.05";
}
