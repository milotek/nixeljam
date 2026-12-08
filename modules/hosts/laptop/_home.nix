{
  config,
  inputs,
  pkgs,
  ...
}: let
  home = config.home.homeDirectory;
in {
  imports = [inputs.sops-nix.homeManagerModules.sops];

  home = {
    packages = with pkgs; [
      proton-vpn

      uv
      gdb
      clang
      clang-tools
      cmake
      gnumake
    ];

    stateVersion = "26.05";
  };

  xdg.userDirs.setSessionVariables = true;

  sops = {
    age.keyFile = "${home}/.config/sops/age/keys.txt";
    defaultSopsFile = ../pc/_secrets/secrets.yaml;
    secrets = {
      key.path = "${home}/.ssh/id_ed25519";
      key-pub.path = "${home}/.ssh/id_ed25519.pub";
      copyparty-password = {};
    };
  };

  programs = {
    zellij.enable = true;

    git = {
      signing = {
        format = "ssh";
        key = "${home}/.ssh/id_ed25519.pub";
        signByDefault = true;
      };
      settings.alias.essa = "push --force";
    };

    zsh.shellAliases = {
      v = "nvim";
      c = "clear";
      e = "exit";
      gcu = "git add . && git commit -m 'Update'";
      cl = "clang++ -std=c++26 -ggdb -pedantic-errors -Wall -Weffc++ -Wextra -Wconversion -Wsign-conversion -Werror";
    };

    rclone = {
      enable = true;
      remotes.copyparty = {
        config = {
          type = "webdav";
          url = "https://files.tek.rip";
          vendor = "other";
          user = config.home.username;
        };
        secrets.pass = config.sops.secrets.copyparty-password.path;
        mounts."/" = {
          enable = true;
          mountPoint = "${home}/files";
          options = {
            vfs-cache-mode = "writes";
            dir-cache-time = "30s";
          };
        };
      };
    };
  };
}
