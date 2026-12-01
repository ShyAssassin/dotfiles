{config, lib, pkgs, ...}: {
  virtualisation = {
    libvirtd = {
      enable = true;
      qemu = {
        swtpm.enable = true;
      };
    };
    spiceUSBRedirection.enable = true;
  };

  programs.virt-manager.enable = true;
  # virtualisation.libvirtd.hooks.qemu."win11" = ./win11.sh;
  # To fix "Unable to find 'efi' firmware" after updating between NixOS versions
  systemd.tmpfiles.rules = [ "L+ /var/lib/qemu/firmware - - - - ${pkgs.qemu}/share/qemu/firmware" ];
}
