{ ... }:

{
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;

  users.users.andrec.extraGroups = [ "libvirtd" ];
}
