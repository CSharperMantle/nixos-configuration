# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

# NixOS-WSL specific options are documented on the NixOS-WSL repository:
# https://github.com/nix-community/NixOS-WSL

{ config, lib, pkgs, ... }:

{
  imports = [
    # include NixOS-WSL modules
    <nixos-wsl/modules>
  ];

  wsl = {
    enable = true;
    defaultUser = "nixos";
    interop.includePath = false;
  };

  nix.package = pkgs.nixVersions.nix_2_28;

  environment.systemPackages = [
    pkgs.vim
    pkgs.git
    pkgs.wget
    pkgs.curl
    pkgs.usbutils
    pkgs.direnv
    pkgs.nix-direnv
    pkgs.coursier
    pkgs.jdk21_headless
    pkgs.metals
    pkgs.nixfmt-rfc-style
    pkgs.cntr
    pkgs.neofetch
    pkgs.gnupg
    pkgs.opensc
    pkgs.pinentry-curses
    pkgs.delta
    pkgs.nmap
  ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It's perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.11"; # Did you read the comment?

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  services.udev = {
    extraRules = ''
      SUBSYSTEM=="usb", ATTR{idVendor}=="20a0", ATTR{idProduct}=="42d4", MODE="0664", GROUP="users"
    '';
  };

  security.sudo = {
    enable = true;
    extraConfig = ''
      Defaults env_keep += "HTTP_PROXY HTTPS_PROXY FTP_PROXY ALL_PROXY NO_PROXY"
      Defaults env_keep += "GIT_AUTHOR_* GIT_COMMITTER_*"
      Defaults env_keep += "EDITOR"
      Defaults env_keep += "GREP_COLOR"
      Defaults env_keep += "SSH_AGENT_PID SSH_AUTH_SOCK"
      Defaults env_keep += "GPG_AGENT_INFO GPG_TTY"
    '';
  };

  programs.vim = {
    enable = true;
    defaultEditor = true;
  };
  programs.ssh = {
    startAgent = true;
  };
  programs.nix-ld = {
    enable = true;
    package = pkgs.nix-ld-rs;
  };
  programs.direnv = {
    enable = true;
  };
  programs.gnupg = {
    agent = {
      enable = true;
      pinentryPackage = pkgs.pinentry-curses;
    };
  };
  programs.git = {
    enable = true;
    config = {
      user = {
        name = "Rong \"Mantle\" Bao";
        email = "webmaster@csmantle.top";
      };
      column = {
        ui = "auto";
      };
      branch = {
        sort = "-committerdate";
      };
      tag = {
        sort = "version:refname";
      };
      push = {
        default = "simple";
        autoSetupRemote = true;
        followTags = true;
      };
      fetch = {
        prune = true;
        pruneTags = true;
      };
      core = {
        fsmonitor = true;
        editor = "vim";
        pager = "delta";
      };
      interactive = {
        diffFilter = "delta --color-only";
      };
      delta = {
        navigate = true;
      };
      merge = {
        conflictstyle = "zdiff3";
      };
      diff = {
        algorithm = "histogram";
      };
      patchid = {
        stable = true;
      };
      init = {
        defaultBranch = "main";
      };
      help = {
        autocorrect = "prompt";
      };
      commit = {
        verbose = true;
      };
      rerere = {
        enabled = true;
        autoupdate = true;
      };
      rebase = {
        autoSquash = true;
        autoStash = true;
        updateRefs = true;
      };
      http = {
        proxy = "http://127.0.0.1:2081";
      };
      https = {
        proxy = "http://127.0.0.1:2081";
      };
    };
  };
}
