# Incident 2 — Login failures

**Symptoms.** Users reported login failures. The supplied timestamped application log contains one earlier successful login followed by database-related errors.

**Investigation and action.** From the incident directory, the following commands extracted the severity field, preserved the message text, and wrote the requested reports. The first and last matching rows establish the observed error window. The Part 3 script was reused for the alert.

```bash
log="$HOME/Samples/application.log"
grep '^[^ ]* ERROR ' "$log" | tee output/login-errors.txt
wc -l < output/login-errors.txt
awk '$2=="ERROR" {sub(/ ERROR /," ");print}' "$log" | tee output/login-times-messages.txt
head -n 1 output/login-errors.txt
tail -n 1 output/login-errors.txt
sed 's/^\([^ ]* \)ERROR /\1CRITICAL /' "$log" > output/login-critical.log
../Part-3-Shell-Scripting/log_summary.sh "$log" | tee output/login-summary.txt
```

**Findings.** The five errors start at 10:03:20 with invalid database credentials and end at 10:10:40 with a refused connection. Timeouts and pool exhaustion also appear. Those messages support several hypotheses. They do not establish a database outage.

**Verification.** The summary reported five ERROR, two WARNING and five INFO entries. Five exceeds the alert threshold of three. The timestamp/message report contains five rows, and the transformed file retains all twelve original entries with only the five ERROR severity labels changed. The original input checksum matched the supplied ZIP.

**Next investigations.** Correlate the timestamps with database authentication logs and recent secret rotations. From the application host, check DNS resolution, the configured endpoint and port, and the database listener. Inspect pool limits and connection lifetimes alongside server load. After correcting a confirmed cause, verify a controlled login and watch the error rate. The supplied log does not contain evidence of a restored login service.

[Terminal evidence](../Screenshots/incidents/09-login.png) · [Error timeline](output/login-times-messages.txt) · [Severity report](output/login-critical.log)
