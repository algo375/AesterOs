#!/usr/bin/env bash
set -e
ROOTFS=$PWD/rootfs
BUILD=$PWD/build
ISO=$BUILD/asteros.iso

debootstrap --arch=amd64 stable $ROOTFS http://deb.debian.org/debian

cat <<EOF | chroot $ROOTFS /bin/bash
apt-get update
apt-get install -y linux-image-amd64 systemd network-manager grub2 sudo \                   xserver-xorg-core xwayland lightdm \                   flatpak python3 python3-pip
EOF

mkdir -p $ROOTFS/usr/lib/asteros
cp -r ../aie $ROOTFS/usr/lib/asteros/aie
cp -r ../shell $ROOTFS/usr/lib/asteros/shell
cp -r ../pkgmgr $ROOTFS/usr/lib/asteros/pkgmgr
cp -r ../sync $ROOTFS/usr/lib/asteros/sync

cp ../services/*.service $ROOTFS/etc/systemd/system/

mkdir -p $BUILD/iso/boot/grub
cp $ROOTFS/boot/vmlinuz-* $BUILD/iso/boot/vmlinuz
cp $ROOTFS/boot/initrd.img-* $BUILD/iso/boot/initrd

cat > $BUILD/iso/boot/grub/grub.cfg <<EOF
set default=0
set timeout=5
menuentry "AsterOS" {
    linux /boot/vmlinuz boot=live quiet splash
    initrd /boot/initrd
}
EOF

grub-mkrescue -o $ISO $BUILD/iso
echo "ISO ready at $ISO"
