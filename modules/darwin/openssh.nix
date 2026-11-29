{
  flake.modules.darwin.openssh = {config, ...}: {
    services.openssh = {
      enable = true;
      extraConfig = ''
        PasswordAuthentication no
        KbdInteractiveAuthentication no
        AuthenticationMethods publickey
        PubkeyAuthentication yes
        PermitRootLogin no
        MaxAuthTries 3
        AllowUsers ${config.system.primaryUser} chi-builder
        ClientAliveCountMax 3
        ClientAliveInterval 60
      '';
    };

    # Remote Login only admits com.apple.access_ssh members, which nests admin alone.
    system.activationScripts.postActivation.text = ''
      dseditgroup -o edit -a chi-builder -t user com.apple.access_ssh
    '';
  };
}
