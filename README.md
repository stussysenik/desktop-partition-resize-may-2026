# Partition Resize Recipe — May 11, 2026

## Goal
Merge 322GB `/data` partition into root. Go from 124GB → ~446GB root.

## Backup (COMPLETE)
- `backup-home-critical.tar.gz` (3.1GB) — configs, Anki, Desktop, etc.
- `backup-data-critical.tar.gz` (2.6GB) — projects, archives, Downloads
- Both on **Google Drive** at `gdrive:pop-os-backup-critical/`

## Step 1: Flash USB
```bash
sudo dd if=/data/pop-os-24.04-amd64-nvidia.iso of=/dev/sdc bs=4M status=progress && sync
```

## Step 2: Boot from USB
- Restart → mash **F12** (Lenovo boot menu)
- Select USB → "Try Demo Mode"

## Step 3: GParted (order matters)
1. Delete `sda1` (322G, /data)
2. Move `sda5` (1G, EFI) to start of free space
3. Move `sda6` (124G, root) next to EFI
4. Resize `sda6` to fill all remaining space (~446G)
5. Click green checkmark → Apply (30-60 min)

## Step 4: Recover bootloader
```bash
# From live USB terminal:
rclone copy gdrive:pop-os-backup-critical/recovery-after-repartition.sh ./
sudo bash recovery-after-repartition.sh
```

## Step 5: Reboot & Restore
```bash
# Back in Pop OS:
rclone copy gdrive:pop-os-backup-critical/ ~/restore-tmp/ --progress
tar -xzf ~/restore-tmp/backup-home-critical.tar.gz -C /home/senik/
tar -xzf ~/restore-tmp/backup-data-critical.tar.gz -C /home/senik/data-restore/
```

## Recovery Script
Also at: `gdrive:pop-os-backup-critical/recovery-after-repartition.sh`

---

### Expected result after reboot:
- `df -h /` → ~446GB available, ~116GB used (70%+ free)
- All installed apps, system config, user accounts intact
- `/data` fstab entry removed (partition no longer exists)
- Restored personal files available in `/home/senik/` and `/home/senik/data-restore/`
