{ config, pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
  ];

  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/sda";
  boot.loader.grub.useOSProber = false;

  networking.hostName = "nixos-vm";
  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Paris";
  i18n.defaultLocale = "fr_FR.UTF-8";
  console.keyMap = "fr";

  services.xserver.enable = true;
  services.xserver.xkb.layout = "fr";
  services.xserver.desktopManager.xfce.enable = true;
  services.xserver.displayManager.lightdm.enable = true;

  virtualisation.vmware.guest.enable = true;

  users.users.jcgalland = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
  };

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    vim
    wget
    curl
    git
    htop
    tree
    unzip
    file
    which
    killall
    inetutils
    dnsutils
    nmap
    tmux
    bat
    ripgrep
    fd
    fzf
    vscode
    python3
    nix-index
    nixpkgs-fmt
    firefox
    p7zip
  ];

  environment.shellAliases = {
    nixapply = "~/nixos-config/apply.sh";
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  system.stateVersion = "24.05";
}
