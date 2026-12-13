#!/system/bin/sh

CHROOT="/data/local/alpine"

if [ "$(id -u)" != "0" ]; then
    echo "Error: Run this script as root (su)."
    exit 1
fi

# mount only if not already mounted
grep -q "$CHROOT/proc " /proc/mounts || mount -t proc /proc "$CHROOT/proc"
grep -q "$CHROOT/sys " /proc/mounts || mount -t sysfs /sys "$CHROOT/sys"
grep -q "$CHROOT/dev " /proc/mounts || mount --bind /dev "$CHROOT/dev"
grep -q "$CHROOT/dev/pts " /proc/mounts || mount --bind /dev/pts "$CHROOT/dev/pts"

echo "Entering Alpine Linux..."
env -i \
    HOME=/root \
    TERM="${TERM:-xterm-256color}" \
    PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    chroot "$CHROOT" /bin/zsh -l

# cleanly unmount after exit
echo "Exiting and unmounting..."
/data/local/stop-alpine.sh
