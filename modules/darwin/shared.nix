{
  flake.modules.darwin.shared = {lib, ...}: {
    shared = {
      aliases.enable = true;
      zsh.enable = true;
    };

    # shared.zsh execs tmux from /etc/zshrc, before ~/.zshrc can apply shared.tmux.autoStartSkipEnv.
    programs.zsh.promptInit = lib.mkForce "";
  };
}
