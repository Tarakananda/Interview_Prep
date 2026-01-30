
#!/bin/bash

#Define Variables

LOG_DIR="/var/log/myapp"
LOG_FILE="/var/log/myapp/log_rotation.log"

#check if Path of the directory exists

if [ ! -d "$LOG_DIR" ]; then
	echo "[$(date)] ERROR: log directory "$LOG_DIR" does not exists !" > "$LOG_FILE"
	exit 1
fi 

#sort all the files that are in between 7 to 30days and zip the files

sudo find "$LOG_DIR" -type -f -name "*.log" -mtime +7 -mtime +30 ! name "*.gz" -exec gzip {} \; -exec echo "[$(date)] Compressed: {}" >> "$LOG_FILE" \;

#Delete compressedlogs older than 30 days

find "$LOG_DIR" -type -f "*.gz" -mtime +30 ! name "*.gz" -exec rm -f {} \; -exec echo "[$(date)] deleted: {}" >> "$LOG_FILE" \;

#successfully executed the script

echo "[$(date)] log rotation successfully completed." >> "$LOG_FILE" 
