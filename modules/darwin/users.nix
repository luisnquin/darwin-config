{inputs, ...}: {
  flake.modules.darwin.users = {
    users = {
      knownUsers = ["chi-builder"];
      knownGroups = ["chi-builder"];
      groups.chi-builder = {
        gid = 502;
        description = "chi-builder";
      };

      users.luisnquin = {
        openssh.authorizedKeys.keys = inputs.identity.lib.ssh.authorizedKeys.rose;
      };

      users.chi-builder = {
        uid = 502;
        isHidden = true;
        gid = 502;
        home = "/Users/chi-builder";
        createHome = true;
        shell = "/bin/bash";
        openssh.authorizedKeys.keys = ["ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAID/kzGM558PdaO3jvTQPXReanQPjAu68Oo46wvLI2Uzh chi@chimera"];
      };
    };
  };
}
