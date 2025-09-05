# 🔄 Automated Backup System

A robust and reliable Bash backup script that automatically protects your important documents every 5 minutes! ⏰💾

## 🚀 Features

<img width="1400" height="720" alt="project-log-backup" src="https://github.com/user-attachments/assets/39112df2-882c-42c5-b489-54c32fc15ee4" />

---
- **⏰ Automated Backups**: Runs every 5 minutes via cron job
- **📁 Safe Archiving**: Creates timestamped tar archives
- **📝 Detailed Logging**: Comprehensive log file for monitoring
- **✅ Error Handling**: Proper success/failure reporting
- **📧 Email Notifications**: Ready for email alerts (optional)
- **🛡️ Safe Filenames**: Uses date format safe for filenames

## 📁 Directory Structure
```
/home/Hesham/project/
├── Documents/ # 📂 Source files to backup
├── backup/ # 💾 Backup destination
│ ├── logs-2023-12-07_14-30-01.tar
│ ├── logs-2023-12-07_14-35-02.tar
│ └── backup.log # 📝 Activity log
└── backup.sh # ⚡ The backup script
```


## ⚙️ Installation

1. **Save the script**:
```bash
nano /home/Hesham/project/backup.sh
```

2. **Make it executable**:
```bash
chmod +x /home/Hesham/project/backup.sh
```

3. **Create backup directory**:
```bash
mkdir -p /home/Hesham/project/backup
```

## 🕐 Setting Up the Cron Job
Set up the script to run every 5 minutes:

```bash
# Edit cron jobs
crontab -e

# Add this line to run every 5 minutes:
*/5 * * * * /home/Hesham/project/backup.sh
```

<img width="730" height="216" alt="Screenshot 2025-09-05 183056" src="https://github.com/user-attachments/assets/0cb26e2b-aef5-45ae-a2fe-2e6a226cc2ce" />


## 📊 Sample Log Output
```text
[2023-12-07 14:30:01] SUCCESS: Backup created at /home/Hesham/project/backup/logs-2023-12-07_14-30-01.tar
[2023-12-07 14:35:02] SUCCESS: Backup created at /home/Hesham/project/backup/logs-2023-12-07_14-35-02.tar
[2023-12-07 14:40:03] ERROR: Backup FAILED for /home/Hesham/project/Documents
```


## 🎨 Customization Options
### 🔧 Modify Source/Destination:
```bash
# Change these variables in the script:
BACKUP_DIR="/path/to/your/backup"
SOURCE_DIR="/path/to/your/documents"
```


### 📧 Enable Email Notifications:
#### Uncomment and configure these lines:

```bash
# echo "Backup SUCCESS: $ARCHIVE" | mail -s "Backup Report" your-email@example.com
# echo "Backup FAILED for $SOURCE_DIR" | mail -s "Backup Report" your-email@example.com
```

### ⏱️ Change Backup Frequency:
#### Edit the cron job:

```bash
# Every hour:
0 * * * * /path/to/backup.sh

# Every day at midnight:
0 0 * * * /path/to/backup.sh

# Every Sunday at 2 AM:
0 2 * * 0 /path/to/backup.sh
```

## 🛠️ Requirements
🐧 Linux/Unix system
📦 tar utility (usually pre-installed)
⏰ cron daemon (automatically running)
📧 mail utility (optional, for email notifications)

---

## 🔍 Monitoring Your Backups
Check recent backups:

```bash
ls -la /home/Hesham/project/backup/
```
View the log file:

```bash
tail -f /home/Hesham/project/backup/backup.log
```
Check cron job status:

```bash
# View cron jobs:
crontab -l
```

 Check cron logs:
```bash
grep CRON /var/log/syslog
```

---

## 🚨 Troubleshooting
### Common Issues:
Permission denied:

```bash
chmod +x /home/Hesham/project/backup.sh
```
Cron not running:

```bash
sudo service cron restart
```
<img width="793" height="657" alt="Screenshot 2025-09-05 182158" src="https://github.com/user-attachments/assets/978b943d-216b-45fa-aed4-5368c95ca31c" />

---
Directory doesn't exist:

```bash
mkdir -p /home/Hesham/project/backup
```
Test the script manually:

```bash
cd /home/Hesham/project/
./backup.sh
```


## Thanks 🥰
