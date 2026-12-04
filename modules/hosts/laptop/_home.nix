{
  lib,
  pkgs,
  ...
}: {
  home = {
    packages = with pkgs; [
      proton-vpn

      uv
      gdb
      clang
      clang-tools
      cmake
      gnumake

      caligula
      sttr
      slides
      pom
      tabiew
      lazyjournal
      mcat
      vhs
      figlet
      pastel
      chafa
      tty-solitaire
      bastet
      peaclock
      cbonsai
      pipes
      cmatrix
    ];

    stateVersion = "26.05";
  };

  xdg.userDirs.setSessionVariables = true;

  programs = {
    zellij.enable = true;

    git.settings.alias.essa = "push --force";

    zsh.shellAliases = {
      v = "nvim";
      c = "clear";
      e = "exit";
      gcu = "git add . && git commit -m 'Update'";
      cl = "clang++ -std=c++26 -ggdb -pedantic-errors -Wall -Weffc++ -Wextra -Wconversion -Wsign-conversion -Werror";
    };
  };

  xdg.configFile."niri/config.kdl".text = lib.mkAfter ''
    output "eDP-1" {
        mode "2880x1800"
        scale 2
    }
  '';
}
