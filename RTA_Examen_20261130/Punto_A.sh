#!/bin/bash
sudo fdisk /dev/sdd <<PART_LVM
n
p
1


t
8e
w
PART_LVM

sudo fdisk /dev/sdc <<PART_SWAP
n
p
1

+512M
t
82
w
PART_SWAP

sudo pvcreate /dev/sdd1
sudo vgcreate vg_datos /dev/sdd1
sudo lvcreate -L 10M -n lv_docker vg_datos
sudo lvcreate -L 1.5G -n lv_multimedia vg_datos

sudo mkfs.ext4 /dev/vg_datos/lv_docker
sudo mkfs.ext4 /dev/vg_datos/lv_multimedia
sudo mkdir -p /var/lib/docker /Multimedia
sudo mount /dev/vg_datos/lv_docker /var/lib/docker
sudo mount /dev/vg_datos/lv_multimedia /Multimedia
sudo systemctl restart docker

sudo mkswap /dev/sdc1
sudo swapon /dev/sdc1

echo "/dev/vg_datos/lv_docker /var/lib/docker ext4 defaults 0 0" | sudo tee -a /etc/fstab
echo "/dev/vg_datos/lv_multimedia /Multimedia ext4 defaults 0 0" | sudo tee -a /etc/fstab
echo "/dev/sdc1 none swap sw 0 0" | sudo tee -a /etc/fstab
