{
  pkgs,
  nixpkgs,
  lib,
  ...
}:
{
  hardware.enableRedistributableFirmware = lib.mkDefault false;

  imports = [
    "${nixpkgs}/nixos/modules/installer/sd-card/sd-image-aarch64-installer.nix"
  ];

  sdImage.postBuildCommands = "dd if=${pkgs.ubootOrangePiZero3}/u-boot-sunxi-with-spl.bin of=$img bs=8 seek=1024 conv=notrunc";
  nixpkgs = {
    config.allowUnfree = true;
    hostPlatform = "aarch64-linux";
    buildPlatform = "x86_64-linux";
  };

  boot = {
    loader = {
      grub.enable = false;
      generic-extlinux-compatible.enable = true;
      efi.canTouchEfiVariables = false;
    };

    supportedFilesystems = lib.mkForce [
      "vfat"
      "ext4"
    ];
    initrd.supportedFilesystems = lib.mkForce [
      "vfat"
      "ext4"
    ];
  };

  networking = {
    hostName = "agent-orange";
    useDHCP = lib.mkForce true;
    firewall = {
      allowedUDPPorts = [1080];
      allowedTCPPorts = [1080];
    };
  };

  services = {

    xray = {
      enable = true;
      settingsFile = "/etc/xray/config.json";
    };

    avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
      publish = {
        enable = true;
        workstation = true;
      };
    };

    openssh = {
      enable = true;
      settings = {
        PasswordAuthentication = true;
        PermitRootLogin = "yes";
      };
    };
  };

  programs = {
    zsh = {
      enable = true;
      enableCompletion = true;
      enableBashCompletion = true;
      vteIntegration = true;
      autosuggestions.enable = true;
      syntaxHighlighting.enable = true;
      histSize = 1000;
      promptInit = ''
        autoload -Uz vcs_info
        precmd() {vcs_info}
        zstyle ':vcs_info:git:*' formats '[%b]'
        setopt PROMPT_SUBST
        PROMPT=$'%{\e[5;3m%}%F{yellow}[%n]%f%F{blue}[%~]%f%F{green}''${vcs_info_msg_0_}%f %{\e[0m%}'
      '';
      ohMyZsh = {
        enable = true;
        plugins = [
          "vi-mode"
        ];
      };
    };

    vim = {
      enable = true;
      defaultEditor = true;
    };
  };

  users = {
    defaultUserShell = pkgs.zsh;
    users.vomit = {
      isNormalUser = true;
      initialPassword = "iamthevomit";
      extraGroups = [ "wheel" ];
    };
  };

  environment = {
    systemPackages = with pkgs; [
      htop
      tree
      ripgrep
      fd
      vim
    ];
    variables = {
      EDITOR = "vim";
      VISUAL = "vim";
    };
  };
  system.stateVersion = "26.05";
}
