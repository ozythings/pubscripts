#!/bin/bash
CHROOT_DIR="/root/my-distro"

if [ ! -d "$CHROOT_DIR/bin" ]; then
    echo "err: $CHROOT_DIR not a valid rootfs. (no /bin found)."
    exit 1
fi

for dir in /dev /proc /sys; do
    mount --bind $dir "$CHROOT_DIR$dir"
done
mount --bind /dev/pts "$CHROOT_DIR/dev/pts"

cp /etc/resolv.conf "$CHROOT_DIR/etc/resolv.conf"

chroot "$CHROOT_DIR" /bin/bash

echo "cleaning up mounts..."
umount -l "$CHROOT_DIR/dev/pts"
umount -l "$CHROOT_DIR/dev"
umount -l "$CHROOT_DIR/proc"
umount -l "$CHROOT_DIR/sys"
