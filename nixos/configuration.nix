{ config, lib, pkgs, ... }:
{
  imports = [ ./hardware-configuration.nix ];

  # Bootloader on the ESP we mounted at /boot/efi
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.efi.efiSysMountPoint = "/boot/efi";

  # Host basics - customize these for your system
  networking.hostName = "nixos";  # Change this to your preferred hostname
  time.timeZone = "America/New_York";  # Change to your timezone

  # User configuration - replace 'user' with your username
  users.users.user = {
    isNormalUser = true;
    extraGroups = [ "wheel" "docker" ];  # Enable sudo and docker
    shell = pkgs.zsh;  # Set zsh as default shell
    # Set your password with: sudo passwd user
  };

  services.openssh.enable = true;
  networking.networkmanager.enable = true;

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    trusted-users = [ "root" "user" ];  # Change 'user' to your username
  };
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      glibc            # dynamic loader + libc
      stdenv.cc.cc     # libstdc++ & libgcc_s
      zlib
      openssl
      curl             # libcurl (often needed by CLIs)
    ];
  };

  programs.git.enable = true;

  programs.direnv.enable = true;
  programs.direnv.nix-direnv.enable = true;

  # Enable zsh system-wide with plugins
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
    ohMyZsh = {
      enable = true;
      plugins = [ "git" "sudo" "docker" "kubectl" "fzf" ];
      theme = "robbyrussell";  # This will be overridden by starship
    };
  };

  # Enable starship prompt
  programs.starship.enable = true;

  # Enable zoxide for better cd
  programs.zoxide.enable = true;

  virtualisation.docker.enable = true;

  boot.binfmt.emulatedSystems = [ "x86_64-linux" ];

  environment.systemPackages = with pkgs; [
    gh  # GitHub CLI
    direnv nix-direnv
    ripgrep
    tree
    fzf
    util-linux
    jq
    curl
    wget
    git
    rsync
    less
    file
    which
    zip
    unzip
    p7zip
    xz
    zstd
    fd
    eza
    bat
    delta
    htop
    btop
    stow  # GNU Stow for managing dotfiles
    zsh   # Z shell
    starship  # Modern prompt
    zoxide    # Better cd command
    # ZSH plugins
    zsh-fzf-tab
    # networking
    iproute2 iputils mtr traceroute nmap socat netcat-openbsd dnsutils whois
    # disks / fs
    util-linux parted gptfdisk ncdu duf dust
    # nix helpers
    nix-output-monitor nix-tree nixpkgs-fmt nil
    # extras
    just
  ];

  swapDevices = [{
    device = "/swapfile";
    size = 2048;  # MiB (use 16384 for 16G)
  }];

  # Pin defaults to current stable
  system.stateVersion = "25.05";
}
