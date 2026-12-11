{inputs, ...}: {
  flake.modules.darwin.rex = {
    config,
    pkgs,
    ...
  }: {
    # The flake ships only the CLI/server binary; the app comes from the cask.
    nix-homebrew = {
      taps."luisnquin/homebrew-rex" = pkgs.runCommand "homebrew-rex-tap" {} ''
        cp -R ${./rex} "$out"
      '';
      trust.taps = ["luisnquin/rex"];
    };
    homebrew = {
      taps = ["luisnquin/rex"];
      casks = ["luisnquin/rex/rex"];
    };

    home-manager.users.${config.system.primaryUser} = {
      imports = [inputs.rex.homeManagerModules.default];
      programs.rex.enable = true;
    };

    # nix-darwin resets PATH per shell; keep the CLI that matches the running Rex server first.
    environment.interactiveShellInit = ''
      if [ -n "$REX_BIN_DIR" ]; then
        export PATH="$REX_BIN_DIR:$PATH"
      fi
    '';
    programs.fish.interactiveShellInit = ''
      if set -q REX_BIN_DIR
        fish_add_path --path --prepend --move $REX_BIN_DIR
      end
    '';
  };
}
