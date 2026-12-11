{
  flake.modules.darwin.dock = {config, ...}: {
    local.dock = {
      enable = true;
      username = config.system.primaryUser;
      entries = [
        {path = "/System/Applications/App Store.app";}
        {path = "/Users/${config.system.primaryUser}/Applications/Home Manager Apps/Helium.app/";}
        {path = "/System/Applications/System Settings.app";}
        {path = "/Applications/Ghostty.app/";}
        {path = "/Applications/Rex.app/";}
        {path = "/System/Applications/Calendar.app/";}
        {path = "/Applications/Nix Apps/OpenDeviceHub.app/";}
      ];
    };
  };
}
