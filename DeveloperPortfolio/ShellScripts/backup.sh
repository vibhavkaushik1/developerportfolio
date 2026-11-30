#!/bin/bash
# ============================================================
# Backup Script - Beginner Developer Portfolio
# Student : Vibhav Kaushik
# Roll No : 2601660020
# Course Outcome : CO2
# ============================================================

# Configuration
SOURCE_DIR="$HOME/Documents"
BACKUP_DIR="$HOME/backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_NAME="backup_$DATE.tar.gz"
LOG_FILE="$BACKUP_DIR/backup.log"

# Create backup directory if it does not exist
mkdir -p "$BACKUP_DIR"

echo "========================================" | tee -a "$LOG_FILE"
echo "Backup started at: $(date)" | tee -a "$LOG_FILE"
echo "Source      : $SOURCE_DIR" | tee -a "$LOG_FILE"
echo "Destination : $BACKUP_DIR/$BACKUP_NAME" | tee -a "$LOG_FILE"

# Perform the backup
if tar -czf "$BACKUP_DIR/$BACKUP_NAME" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")" 2>>"$LOG_FILE"; then
    echo "SUCCESS: Backup created successfully." | tee -a "$LOG_FILE"
    echo "File size: $(du -h "$BACKUP_DIR/$BACKUP_NAME" | cut -f1)" | tee -a "$LOG_FILE"
else
    echo "ERROR: Backup failed!" | tee -a "$LOG_FILE"
    exit 1
fi

echo "Backup finished at: $(date)" | tee -a "$LOG_FILE"
echo "========================================" | tee -a "$LOG_FILE"
