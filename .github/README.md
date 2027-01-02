# MacOS config (nix)

## Setup

1. Complete the initial macOS setup (use a pretty simple password, like 123456, you can change it later)
2. Update computer's name to "rose"
3. Execute `xcode-select --install` (Command Line Tools)
4. Install Xcode from the App Store and launch it once, to let it finish its
   components and to accept the license. Nothing in the switch needs it, but
   MiniSim drives its iOS simulators through it at runtime. Start the download
   now; the steps below run alongside it
5. Install [Determinate Nix](https://docs.determinate.systems/) with its macOS package. It upgrades outside
   of this flake: `sudo determinate-nixd upgrade`
6. Generate ssh key: `ssh-keygen -t ed25519 -C "your_email@example.com"`
7. Add the generated key to your github account
8. Clone this repo: `nix run nixpkgs#git -- clone git@github.com:luisnquin/darwin-config.git ~/.dotfiles`
9. cd ~/.dotfiles
10. Attach the external SSD; the switch mounts it at `/ext` and fails without it
11. Execute `sudo nix run nix-darwin/master#darwin-rebuild -- switch --flake .#rose`
12. Execute `sudo tailscale up --ssh`
13. Keep FileVault off, or turn it off now with `sudo fdesetup disable`. Its
    pre-boot prompt runs before launchd, so after a power cut or a panic the
    machine sits there with no sshd and no tailscaled, and macOS refuses
    auto-login while it is on. Then let the user agents start after a restart:
    `sudo sysadminctl -autologin set -userName luisnquin -password -`
14. Sharing > Enable Screen Sharing; the switch turns Remote Login on by itself
15. Privacy & Security > Full Disk Access > add the terminal, otherwise TCC denies
    it `/ext` over ssh with `Operation not permitted`, and sshd cannot raise the
    consent prompt itself
16. Run `android-sdk-provision` unless `/ext/cache/android/sdk` is already
    populated; it downloads ~11G. MiniSim shells out to the emulator in there
    and reports status code 127 until it exists

## Rebuild

```shell
$ sudo darwin-rebuild switch --flake .#rose
```
