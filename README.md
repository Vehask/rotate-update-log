# rotate-update-log.sh

A simple monthly log rotation script. Moves `update.log` to `update-MM-YY.log` at the beginning of each month.

## What It Does

- Archives the current `update.log` to `update-<month>-<year>.log` (e.g., `update-01-26.log` for January 2026)
- Creates a fresh, empty `update.log` with proper permissions
- Runs instantly — no configuration files needed

## Log Location

All logs are stored in `/var/log/update-logs/`:

```
/var/log/update-logs/
├── update.log              # Current log
├── update-01-26.log        # Archived: January 2026
├── update-02-26.log        # Archived: February 2026
└── ...
```

## Usage

### Manual Run

```bash
# Make executable
chmod +x rotate-update-log.sh

# Run manually
./rotate-update-log.sh
```

### Set Up as a Cron Job

To automatically rotate the log on the 1st of every month:

```bash
# Edit crontab
crontab -e

# Add this line to run at midnight on the 1st of each month:
0 0 1 * * /path/to/rotate-update-log.sh
```

Or place it in `/etc/cron.monthly/`:

```bash
# Copy to monthly cron directory
cp rotate-update-log.sh /etc/cron.monthly/
chmod +x /etc/cron.monthly/rotate-update-log.sh
```

## Example

Before rotation (`update.log` is 2 months old):

```bash
$ ls -la /var/log/update-logs/
-rw-r--r-- 1 root root 5.2M Jan 31 23:59 update.log
```

After rotation (cron runs on Feb 1st):

```bash
$ ls -la /var/log/update-logs/
-rw-r--r-- 1 root root    0 Feb  1 00:00 update.log       # Fresh log
-rw-r--r-- 1 root root 5.2M Feb  1 00:00 update-01-26.log # Archived
```

## Customization

To change the log directory, edit the `LOG_DIR` variable in the script:

```bash
LOG_DIR="/var/log/update-logs"   # Change this to your preferred path
```

## License

MIT