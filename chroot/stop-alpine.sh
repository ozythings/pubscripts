#!/system/bin/sh

CHROOT="/data/local/alpine"

if [ "$(id -u)" != "0" ]; then
    echo "Error: Run this script as root (su)."
    exit 1
fi

for mp in dev/pts dev sys proc; do
    if grep -q "$CHROOT/$mp " /proc/mounts; then
        umount "$CHROOT/$mp" || umount -l "$CHROOT/$mp"
    fi
done

if grep -q "$CHROOT/" /proc/mounts; then
    echo "Warning: Some mount points are still active."
else
    echo "Alpine chroot unmounted cleanly."
fi
