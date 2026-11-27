# Linux Practical Assignment

**Student:** Vipul Jain · **Batch:** NOV26 · **Trainer:** Sarika · **Date:** 27 November 2026

Linux administration, text processing, shell scripting, incident investigation and health monitoring on an Ubuntu 24.04.5 LTS QEMU virtual machine. The VM uses UTC. Codex wrote and executed the assessed work on Vipul Jain’s behalf under the trainer authorization reported by Vipul. The screenshots show those AI-assisted terminal sessions. All incident measurements and generated reports came from the lab or the supplied sample data.

| Part | Completed work | Evidence |
| --- | --- | --- |
| 1 · Basic Linux | Created the application directory under `/opt/company`, copied, renamed and moved logs, and recorded ownership and permissions. | [Commands](Part-1-Basic-Linux/commands.txt), [directory listing](Part-1-Basic-Linux/directory_listing.txt), [screenshot](Screenshots/part-1/) |
| 2 · Text processing | Completed all server log and employee queries. Wrote the transformed log separately. | [Scripts and outputs](Part-2-Text-Processing/), [screenshots](Screenshots/part-2/) |
| 3 · Shell scripting | Ran parity, file access, root usage, resource summary, directory backup and log summary scripts. | [Scripts and generated files](Part-3-Shell-Scripting/), [screenshots](Screenshots/part-3/) |
| 4 · Incidents | Investigated disk capacity, login errors, CPU/memory and script permissions. Each note records symptoms, commands, findings, action and verification. | [Incident notes and reports](Part-4-Incident-Scenarios/), [screenshots](Screenshots/incidents/) |
| 5 · Health monitoring | Generated the timestamped report, tested a running and an absent process, and configured the daily 09:00 UTC cron bonus. | [Script, report and cron entry](Part-5-Health-Monitoring/), [screenshots](Screenshots/part-5/) |

All five practical sections and the cron bonus were completed. Uploading the repository and delivering its URL to the trainer are separate submission steps.

## Run the work

Use Bash on an Ubuntu lab VM. Extract the trainer's sample ZIP into `~/Samples` so it directly contains `employees.txt`, `server.log` and `application.log`. Keep this input directory outside the repository. The employee file contains comma-separated training data with no header.

**Part 1.** On a fresh VM, run `bash -ev Part-1-Basic-Linux/commands.txt` from the repository root. The file checks the target is unused before creating anything. The commands require sudo for the initial directory and ownership. The blank log created here is separate from the incident input.

**Part 2.** From the repository root:

```bash
cd Part-2-Text-Processing
./grep_tasks.sh ~/Samples/server.log | tee output/server-analysis.txt
./sed_tasks.sh ~/Samples/server.log output
./awk_cut_tasks.sh ~/Samples/employees.txt | tee output/employee-analysis.txt
```

Anchoring severity at the start of each server line distinguishes ERROR entries from mentions in message text. The employee filters compare fields exactly. Numeric sorting on field four ranks salaries. Sorting department names before `uniq -c` groups repeated values together. The strictly-greater filter excludes a salary of exactly 40000.

**Part 3.** From the repository root:

```bash
cd Part-3-Shell-Scripting
./even_odd.sh -7
./file_check.sh ~/Samples/server.log
./disk_alert.sh
./resource_summary.sh
(cd output && ../directory_backup.sh /opt/company/logs)
./log_summary.sh ~/Samples/application.log
```

The backup script accepts a directory, writes a uniquely named timestamped archive in the current directory and checks that tar can read it. The recorded backup was also reopened and its contents compared with the source. Root usage triggers WARNING above 80%. Log analysis triggers ALERT above three ERROR entries. Both strict boundaries were tested with controlled inputs in addition to the live runs.

**Part 4.** Each [incident note](Part-4-Incident-Scenarios/) contains the investigation commands and explains the action taken. The disk exercise used a dedicated ext4 mount and archived only its deliberately aged lab log. The permissions exercise used a harmless deployment check.

**Part 5.** From the repository root:

```bash
cd Part-5-Health-Monitoring
./server_health.sh cron
cat server_report.txt
```

Pass the kernel process name as shown by `ps -e -o comm=`. Each successful run replaces the report beside the script. The report uses available memory, includes five process rows, and records the result of a literal process-name check. The installed [crontab entry](Part-5-Health-Monitoring/crontab.txt) uses the VM's absolute path. On another lab, adapt that path and use `crontab -e` to preserve existing jobs. The permanent entry was syntax-checked and read back. A temporary one-minute entry let the active cron daemon execute the same command during verification. Its output matched the saved report byte for byte. The temporary entry was then removed and the daily 09:00 UTC entry rechecked. The scheduled 09:00 occurrence itself was still in the future.

## Execution reflections

These answers describe the AI-assisted run.

- **Most difficult task.** The disk incident required identifying the correct filesystem, placing the archive on a different mount and verifying its contents before freeing space. Root itself had ample capacity.
- **Concept for further practice.** CPU attribution across sampling intervals. In the captured snapshot, the measurement tools briefly topped the process ranking while the interval samples showed 99% idle CPU.
- **Symptom versus cause.** Failed login was the reported symptom. Invalid credentials, refused connections, a timeout and pool exhaustion were observed. The log supports investigating authentication and connectivity. It does not establish which component first failed.
