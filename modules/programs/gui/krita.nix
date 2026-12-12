# Krita: painting and drawing, with pen pressure
{aspects, ...}: {
  flake.modules.nixos.krita = {
    imports = [aspects.home-manager];

    home-manager.sharedModules = [
      ({pkgs, ...}: {
        home.packages = [pkgs.krita];

        home.persistence."/persist" = {
          directories = [".local/share/krita"];
          files = [".config/kritarc"];
        };
      })
    ];
  };
}
