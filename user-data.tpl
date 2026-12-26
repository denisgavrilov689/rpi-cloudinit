#cloud-config
hostname: ${NODE}
manage_etc_hosts: true
timezone: Europe/Moscow

users:
  - name: rpi
    groups: [sudo]
    shell: /bin/bash
    sudo: "ALL=(ALL) NOPASSWD:ALL"
    lock_passwd: true
    ssh_authorized_keys:
      - ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIN6XQGCGTvCXRPcde9plvoBHyQWphxdB3RUKwsNOJNFf RPI

ssh_pwauth: false

package_update: true
packages:
  - python3        # для Ansible
#  - open-iscsi     # для iSCSI-томов Synology
#  - nfs-common     # для NFS

runcmd:
  - [systemctl, enable, --now, ssh]
  # cgroups для k3s; cmdline.txt должен остаться одной строкой
#  - grep -q cgroup_enable=memory /boot/firmware/cmdline.txt || sed -i '1 s/$/ cgroup_memory=1 cgroup_enable=memory/' /boot/firmware/cmdline.txt

power_state:
  mode: reboot     # чтобы применились cgroups