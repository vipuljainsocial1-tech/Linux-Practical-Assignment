# Incident 4 — Deployment script returns permission denied

**Symptoms and investigation.** In the VM, the developer account was `student`. Direct execution of a harmless deployment-check script failed with exit status 126. The file belonged to `student:student` and had mode 640. The owner could read and write the file but lacked execute permission.

```bash
cd ~/incident-lab/deploy
id -un
ls -l deploy.sh
./deploy.sh
chmod u+x deploy.sh
ls -l deploy.sh
./deploy.sh
```

**Action and verification.** Granting only owner execute changed 640 to 740 (`rwxr-----`). The same account then ran the same file successfully and received “Lab deployment check passed.” The group retained read access and others received no access.

In the requested example `rwxr-xr-x` (755), the owner may read, write and execute. The group and others may read and execute. `chmod` changes mode bits. `chown` changes the owner or group. Ownership already matched the intended user here.

If execution still fails, check directory traversal permissions with `namei -l`, any ACLs, the mount's `noexec` option, and whether the shebang names an accessible interpreter. Check for CRLF line endings if the interpreter path appears correct.

[Permission failure and verified fix](../Screenshots/incidents/11-permissions.png)
