# ssh-log-analyzer

Two Bash scripts: one detects suspicious SSH logins in a log file, the other makes daily backups.

## analyze.sh

```
./analyze.sh sample.log
```

Shows failed logins, top 5 source IPs, targeted usernames and an alert for IPs that logged in and have 3 or more failed attempts.

Example output:

```
Failed logins:
4
Top 5 IPs:
      3 203.0.113.7
      1 198.51.100.4
Targeted users:
      2 root
      1 test
      1 admin
Alerts:
ALERT: 203.0.113.7 logged in as root and has multiple failed attempts
```

## backup.sh

```
./backup.sh ~/projects
```

Creates a dated archive in `~/backups` and deletes archives older than 7 days.

Run it daily at 20:00 with cron:

```
0 20 * * * /path/to/backup.sh /path/to/folder >> /path/to/backup.log 2>&1
```

## Limitations

- The alert does not check whether the failed attempts came before the login.
- Backups stay on the same machine, so they do not protect against disk failure or theft.
- If the computer is off at the scheduled time, cron skips that day's backup.

## What I learned

- Combining small commands (grep, awk, sort, uniq) with pipes to get answers from a log file.
- Stopping a script when a step fails: old backups are deleted only after the new one is created.
- Scheduling a script with cron, using full paths and a log file for its output.
