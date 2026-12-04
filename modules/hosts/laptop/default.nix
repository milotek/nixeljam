{
  aspects,
  inputs,
  ...
}: {
  flake.nixosConfigurations.laptop = inputs.nixpkgs.lib.nixosSystem {
    modules = with aspects; [
      base

      {
        networking.hostName = "laptop";
        nixeljam = {
          username = "milotek";
          git = {
            name = "Milo Tekchandani";
            email = "milo@milotek.dev";
          };
          extraLocale = "en_US.UTF-8";
        };

        time.timeZone = "Europe/London";
        i18n.defaultLocale = "en_GB.UTF-8";
        services.xserver.xkb.layout = "gb";
      }

      inputs.nixos-hardware.nixosModules.lenovo-thinkpad-x1-yoga
      inputs.nixos-hardware.nixosModules.common-pc-ssd
      inputs.disko.nixosModules.disko

      audio
      bluetooth
      fonts
      systemd-boot
      tailscale

      tuigreet
      niri
      noctalia
      desktop
      ghostty
      google-chrome
      nautilus
      loupe
      evince
      file-roller
      vlc
      obsidian
      onlyoffice
      vscode
      gnome-text-editor
      discord
      spotify

      tui
      ai
      docker
      tidyname

      ./_disko.nix
      ./_configuration.nix
    ];
  };
}
