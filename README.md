# 📝 Session Logger Script

This Bash script records your terminal activity into timestamped log files. Logs are saved in the ~/sessions/ directory for later review.

📂 Features

Creates a ~/sessions directory if it doesn’t exist.

Generates log filenames based on date and time (MM_DD_YY_HH-MM-SS.log).

Starts logging only if no active logging session is already running.

Uses script --quiet --flush for immediate and silent logging.

🚀 Usage

Save the script (e.g., session_logger.sh).

Make it executable:
chmod +x session_logger.sh


Run it:
./spy.sh

a log file will be created in :
~/sessions/<timestamp>.log

⚠️ Caution

Sensitive Data Risk: Everything you type and see will be logged, including:

Passwords

API keys, tokens, SSH credentials

Confidential project data

Disk Usage: Long sessions may generate large log files.

Privacy: Do not share logs unless reviewed and sanitized.

Security: If logs contain sensitive information, delete securely:

shred -u ~/sessions/*.log