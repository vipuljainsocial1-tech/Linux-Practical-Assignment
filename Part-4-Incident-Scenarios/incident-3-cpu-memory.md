# Incident 3 — Reported CPU and memory pressure

**Symptoms.** The ticket described a slow application, 95% CPU and 90% memory. The Ubuntu VM was sampled to determine whether either condition was present during the investigation.

**Investigation.**

```bash
uptime
free -h
vmstat 1 3
ps -eo pid,comm,pcpu --sort=-pcpu | head -n 6
ps -eo pid,comm,rss --sort=-rss | head -n 6
pid=$(pgrep -xo cron)
ps -p "$pid" -o pid,ppid,user,stat,etime,pcpu,pmem,comm
grep -E '^(Name|State|VmRSS|Threads):' "/proc/$pid/status"
```

**Findings.** The 1-, 5- and 15-minute load averages were 1.12, 0.62 and 0.54. Available memory was 1.1 GiB out of 1.4 GiB total. The two interval samples after the initial boot-average row in `vmstat` showed 99% CPU idle. The CPU ranking briefly placed the measuring process `ps` first, followed by `head`. The RSS ranking placed `multipathd` first at 27,300 KiB. The two rankings answer different questions. Process %CPU is an average over each process's lifetime and can exceed 100% across CPUs.

**Action and verification.** The follow-up samples did not show sustained contention, so no process was terminated. A PID inspection confirmed PID 768 was the root-owned, sleeping `cron` process with one thread and 2,748 KiB RSS. On an affected host, repeat sampling during the slowdown and correlate it with request latency before restarting a service.

`kill PID` sends SIGTERM by default and lets a process handle shutdown, flush data and release resources. `kill -9 PID` sends SIGKILL, which the process cannot catch. For a service, use its service manager when appropriate, confirm the PID and owner, then recheck service health. Avoid forced termination of databases, processes writing data or critical services without a recovery plan.

[CPU, memory and PID evidence](../Screenshots/incidents/10-cpu.png)
