# Incident 1 — Upload volume at 95%

**Symptoms.** The ticket reported failed uploads and 95% disk use. For the exercise, a 96 MiB file backed a dedicated ext4 loop mount under `~/incident-lab/upload-volume`. A deliberately aged, closed lab log occupied that mount. All changes below targeted that fixture.

**Investigation.** These commands identified the affected mount, ranked usage within each filesystem, searched for regular files over 500 MiB, and checked the age of the logs.

```bash
volume="$HOME/incident-lab/upload-volume"
df -hPT / "$volume"
du -ahx "$volume" | sort -hr | head -n 6
sudo du -x -h -d 1 / | sort -hr | head -n 8
sudo find / "$volume" -xdev -type f -size +500M -printf '%s %p\n'
find "$volume/logs" -type f -name '*.log' -mtime +30 -ls
```

**Findings.** The root volume was at 20%. Its largest directory was `/usr` at 1.5 GiB. The upload mount was at 95%, with 4.3 MiB available. Its old log accounted for 83,570,688 bytes. The search returned no regular file over 500 MiB on either filesystem. The unprivileged size scan reported permission denied for ext4's `lost+found`. A follow-up privileged inspection found an empty directory using 16 KiB.

**Action.** In production, first confirm retention and audit requirements, whether a process still has the file open, the owner's approval, and where a tested, recoverable archive may be kept. In the VM, the fixture was closed. Its archive went to the separate root filesystem. Only the identified lab file was removed after both checks succeeded.

```bash
old="$volume/logs/upload-old.log"
archive="$HOME/incident-lab/archive/upload-old.log.gz"
gzip -c -- "$old" > "$archive"
if gzip -t -- "$archive" && gzip -dc -- "$archive" | cmp - "$old"; then
    rm -- "$old"
fi
df -hPT "$volume"
touch "$volume/upload-check" && ls -l "$volume/upload-check"
```

**Verification.** Used space dropped from 80 MiB to 28 KiB. The mount showed 1% use and 84 MiB available. A write succeeded as the student user. This verifies recovered capacity and a filesystem write in the lab. An application-level upload would be the final service check on a real server.

[Disk investigation](../Screenshots/incidents/07-disk-before.png) · [Archive and write verification](../Screenshots/incidents/08-disk-after.png)
