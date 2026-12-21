{pkgs, ...}: {
  imports = [
    ../../home/programs/common.nix
    ../../home/programs/maker.nix
    ../../home/programs/gaming.nix
    ../../home/programs/switch.nix
    ../../home/programs/obsidian.nix
  ];

  home.packages = with pkgs; [
    # logseq
    reaper
    prismlauncher
    jellyfin-desktop
  ];

  programs.bash.shellAliases.rebootwindob = "systemctl reboot --boot-loader-entry=windows_10.conf";
}
