{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    home-manager
    vim
    neovim
    git
    cmake

    protobuf
    iproute2mac

    # GPG
    gnupg
    pinentry_mac

    # Utilities
    jq
    ripgrep
    ffmpeg-full
    mkvtoolnix-cli
    flac

    # Shell
    nushell
    zellij

    # VPN
    tailscale

    # Go
    go
    gopls
    delve
    golangci-lint
    gofumpt

    # Rust
    rustup

    # Node.js
    fnm

    # Secrets
    sops

    # Nix
    direnv

    # Load testing
    k6

    # Infrastructure
    terraform

  ];

  environment.variables.EDITOR = "nvim";

  # Karabiner-Elements is installed via Homebrew.
  # services.karabiner-elements.enable = true;
  services.tailscale.enable = true;
}
