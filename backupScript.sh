#! /bin/bash

# Directories
BACKUP_DIR="/home/Hesham/project/backup"
SOURCE_DIR="/home/Hesham/project/Documents"

timing=$(date +%F_%H-%M-%S)

# Filenames
ARCHIVE="$BACKUP_DIR/logs-$timing.tar"
LOGFILE="$BACKUP_DIR/backup.log"

# Run tar with error handling
if tar -cf "$ARCHIVE" "$SOURCE_DIR" 2>>"$LOGFILE"; then
    echo "[$(date)] SUCCESS: Backup created at $ARCHIVE" >> "$LOGFILE"

    # Optional: send mail if configured
    # echo "Backup SUCCESS: $ARCHIVE" | mail -s "Backup Report" hesham@example.com
else
    echo "[$(date)] ERROR: Backup FAILED for $SOURCE_DIR" >> "$LOGFILE"

    # Optional: send mail if configured
    # echo "Backup FAILED for $SOURCE_DIR" | mail -s "Backup Report" hesham@example.com
fi
