#!/bin/bash

MNT=/opt/arm-rootfs

cleanup() {
    echo "Unmounting..."
    sudo umount $MNT/dev/pts
    sudo umount $MNT/dev
    sudo umount $MNT/proc
    sudo umount $MNT/sys
    sudo umount $MNT/run
}
trap cleanup EXIT

sudo mount -t devtmpfs devtmpfs $MNT/dev
sudo mkdir -p $MNT/dev/pts
sudo mount -t devpts devpts $MNT/dev/pts -o gid=5,mode=620
sudo mount -t proc proc $MNT/proc
sudo mount -t sysfs sysfs $MNT/sys
sudo mount -t tmpfs tmpfs $MNT/run

sudo cp /etc/resolv.conf $MNT/etc/resolv.conf

sudo chroot $MNT qemu-arm-static /bin/bash
