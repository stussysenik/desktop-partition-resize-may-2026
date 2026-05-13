# Desktop Backup — May 12, 2026

Pop OS 24.04 partition resize. 124GB root → 446GB root.

## Backup Contents (Google Drive: `pop-os-backup-critical/`)

| File | Size | Status |
|------|------|--------|
| `backup-home-critical.tar.gz` | 4.5G | Verified (gzip -t OK) |
| `backup-data-critical.tar.gz` | 2.6G | Verified (gzip -t OK) |
| `recovery-after-repartition.sh` | 966B | Ready |

## Steps

1. USB flashed with Pop OS 24.04 NVIDIA ISO
2. Reboot → F12 → USB → Try Demo Mode
3. GParted: Delete sda1 → Move sda5 to start → Move sda6 next → Resize sda6 to fill disk
4. `rclone copy gdrive:pop-os-backup-critical/recovery-after-repartition.sh ./ && sudo bash recovery-after-repartition.sh`
5. Reboot → Restore tarballs

## Restore Commands

```bash
rclone copy gdrive:pop-os-backup-critical/ ~/restore-tmp/ --progress
tar -xzf ~/restore-tmp/backup-home-critical.tar.gz -C /home/senik/
tar -xzf ~/restore-tmp/backup-data-critical.tar.gz -C /home/senik/data-restore/
```

## Expected Result
- df -h / → 446GB total, ~116GB used (74% free)
- System boots normally via systemd-boot
- All apps and configs preserved
