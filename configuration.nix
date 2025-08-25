# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
  ];

  # ================================
  # BOOTLOADER CONFIGURATION
  # ================================
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # ================================
  # NETWORK CONFIGURATION
  # ================================
  networking.hostName = "nixos-minimal"; # Define your hostname
  networking.networkmanager.enable = true;

  # ================================
  # LOCALE & TIME
  # ================================
  time.timeZone = "Asia/Ho_Chi_Minh"; # Adjust timezone for Vietnam
  i18n.defaultLocale = "en_US.UTF-8";
  
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "vi_VN.UTF-8";
    LC_IDENTIFICATION = "vi_VN.UTF-8";
    LC_MEASUREMENT = "vi_VN.UTF-8";
    LC_MONETARY = "vi_VN.UTF-8";
    LC_NAME = "vi_VN.UTF-8";
    LC_NUMERIC = "vi_VN.UTF-8";
    LC_PAPER = "vi_VN.UTF-8";
    LC_TELEPHONE = "vi_VN.UTF-8";
    LC_TIME = "vi_VN.UTF-8";
  };

  # ================================
  # DISPLAY & GRAPHICS
  # ================================
  # Enable the X11 windowing system
  services.xserver.enable = true;
  
  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable OpenGL
  hardware.opengl = {
    enable = true;
    driSupport = true;
    driSupport32Bit = true;
  };

  # ================================
  # WAYLAND & HYPRLAND
  # ================================
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  # Enable Wayland support
  environment.sessionVariables = {
    WLR_NO_HARDWARE_CURSORS = "1";
    NIXOS_OZONE_WL = "1";
  };

  # XDG portal for screen sharing, file picking etc.
  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  # ================================
  # AUDIO
  # ================================
  sound.enable = true;
  hardware.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };

  # ================================
  # USER CONFIGURATION
  # ================================
  users.users.mata = {
    isNormalUser = true;
    description = "Mata";
    extraGroups = [ "networkmanager" "wheel" "audio" "video" ];
    shell = pkgs.zsh;
    packages = with pkgs; [
      # Terminal & Shell
      ghostty
      alacritty # backup terminal
      zsh
      oh-my-zsh
      
      # Desktop Environment essentials
      waybar
      wofi
      dunst
      swww
      grim
      slurp
      wl-clipboard
      
      # File management
      thunar
      ranger
      
      # Development tools
      git
      neovim
      vim
      curl
      wget
      
      # System utilities
      htop
      tree
      unzip
      zip
      
      # Fonts
      noto-fonts
      noto-fonts-cjk
      noto-fonts-emoji
      font-awesome
      (nerdfonts.override { fonts = [ "JetBrainsMono" "FiraCode" ]; })
    ];
  };

  # Enable zsh system-wide
  programs.zsh.enable = true;

  # ================================
  # SYSTEM PACKAGES
  # ================================
  environment.systemPackages = with pkgs; [
    # System essentials
    wget
    curl
    git
    neovim
    
    # Wayland utilities
    wlroots
    wayland
    wayland-protocols
    wayland-utils
    
    # Graphics and multimedia
    mesa
    vulkan-loader
    vulkan-validation-layers
    
    # Network tools
    networkmanager
    
    # File system tools
    ntfs3g
    exfat
  ];

  # ================================
  # SERVICES
  # ================================
  # Enable the OpenSSH daemon
  services.openssh.enable = true;

  # Enable CUPS to print documents
  services.printing.enable = true;

  # Enable touchpad support (if laptop)
  services.xserver.libinput.enable = true;

  # ================================
  # SECURITY & PERMISSIONS
  # ================================
  # Enable sudo for wheel group
  security.sudo.wheelNeedsPassword = true;

  # Polkit for privilege escalation
  security.polkit.enable = true;

  # ================================
  # FONTS
  # ================================
  fonts = {
    packages = with pkgs; [
      noto-fonts
      noto-fonts-cjk
      noto-fonts-emoji
      liberation_ttf
      fira-code
      fira-code-symbols
      font-awesome
      (nerdfonts.override { fonts = [ "JetBrainsMono" "FiraCode" "Hack" ]; })
    ];
    
    fontconfig = {
      enable = true;
      defaultFonts = {
        serif = [ "Noto Serif" ];
        sansSerif = [ "Noto Sans" ];
        monospace = [ "JetBrainsMono Nerd Font" ];
      };
    };
  };

  # ================================
  # NIX CONFIGURATION
  # ================================
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Enable flakes and new command
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Automatic garbage collection
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 1w";
  };

  # Auto-optimise store
  nix.settings.auto-optimise-store = true;

  # ================================
  # SYSTEM VERSION
  # ================================
  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "24.05"; # Did you read the comment?
}
