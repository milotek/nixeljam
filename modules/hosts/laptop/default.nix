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

        users.users.milotek.openssh.authorizedKeys.keys = [inputs.self.lib.tailnet.key];
      }

      inputs.nixos-hardware.nixosModules.common-pc-laptop
      inputs.nixos-hardware.nixosModules.common-pc-ssd
      "${inputs.nixos-hardware}/common/cpu/intel/meteor-lake"
      inputs.disko.nixosModules.disko

      audio
      bluetooth
      fonts
      systemd-boot
      tailscale
      ssh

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
      vscode
      gnome-text-editor
      discord
      spotify
      obs-studio
      krita
      krita

      tui
      ai
      steam
      roblox
      docker
      tidyname

      ./_disko.nix
      ./_configuration.nix
    ];
  };
}
