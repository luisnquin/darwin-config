{inputs, ...}: {
  flake.modules.darwin.nix = {
    config,
    lib,
    ...
  }: {
    determinateNix = {
      customSettings = {
        eval-cores = 0;
        lazy-trees = true;
        # The module points this at the file below, which would drop every
        # other registry entry. That file is already read as the system registry.
        flake-registry = lib.mkForce null;
      };
      determinateNixd = {
        # Aborts on dead .app bundles, so roomy-gc collects instead.
        garbageCollector.strategy = "disabled";
        telemetry.sentry.endpoint = null;
      };
      nixosVmBasedLinuxBuilder.enable = true;
      registry.nixpkgs.to = {
        type = "path";
        path = config.nixpkgs.flake.source;
      };
      shellCompletions.enable = false;
    };

    environment.variables.NIX_PATH = "nixpkgs=flake:nixpkgs";

    launchd.daemons.nix-optimise = {
      command = "/nix/var/nix/profiles/default/bin/nix-store --optimise";
      serviceConfig.StartCalendarInterval = [
        {
          Weekday = 7;
          Hour = 4;
          Minute = 15;
        }
      ];
    };

    nixpkgs = {
      hostPlatform = "aarch64-darwin";
      overlays = [
        inputs.nixpkgs-extra.overlays.default
        inputs.nixos-config-overlays.overlays.default
        inputs.self.overlays.minisim
        inputs.self.overlays.pymobiledevice3
        inputs.self.overlays.roomy
      ];
      config.allowUnfree = true;
    };

    system = {
      primaryUser = "luisnquin";
      stateVersion = 7;
    };
  };
}
