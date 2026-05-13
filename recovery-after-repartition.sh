#!/bin/bash
# Run this AFTER repartitioning from the live USB
# It fixes fstab and restores bootloader

set -e

echo "=== Post-Repartition Recovery ==="

# 1. Mount the root partition
echo "[1/4] Mounting root partition..."
mount /dev/sda6 /mnt
mount /dev/sda5 /mnt/boot/efi

# 2. Remove /data from fstab (partition no longer exists)
echo "[2/4] Cleaning fstab..."
sed -i '/\/data/d' /mnt/etc/fstab

# 3. Restore bootloader entry (in case partition order changed)
echo "[3/4] Reinstalling bootloader..."
mount --bind /dev /mnt/dev
mount --bind /proc /mnt/proc
mount --bind /sys /mnt/sys
chroot /mnt bootctl install

# 4. Update initramfs (belt & suspenders)
echo "[4/4] Updating initramfs..."
chroot /mnt update-initramfs -u

echo "=== Done! You can reboot now. ==="
echo "After reboot, restore data with:"
echo "  rclone copy gdrive:pop-os-backup/home/senik /home/senik --progress"
echo "  rclone copy gdrive:pop-os-backup/data /home/senik/data-restore --progress"
