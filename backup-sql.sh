#!/bin/bash

if [ -z "$1" ]
then 
    echo -e "ERROR: Please enter a configuration file path\nUsage: ./backup-sql.sh path"
    exit 1
fi

if [ ! -f "$1" ]
then
    echo "ERROR: No such file or directory"
    exit 1
fi

source "$1"

export PGPASSWORD="$DB_PASS"

BACKUP_FILE="$BACKUP_PATH/$BACKUP_PREFIX.$(date +%Y.%m.%d_%H%M%S).tar.gz"
LOG_FILE="$BACKUP_PATH/$BACKUP_PREFIX.$(date +%Y.%m.%d_%H%M%S).log"

echo "[ $(date +%d-%m-%Y %T) ] Starting backup process for database $DB_BASE" | tee -a "$LOG_FILE"

if [[ $(find "$BACKUP_PATH" -type f -name "$BACKUP_PREFIX*" | wc -l) -ge "$BACKUP_COUNT" ]]
then
    old=$(find "$BACKUP_PATH" -type f -name "$BACKUP_PREFIX*" | sort | head -n 1) 
    rm -f "$old"
fi

backup_size=$(pg_dump -h "$DB_HOST" -U "$DB_USER" -F t "$DB_BASE" | gzip -c | wc -c)
echo "[ $(date +%d-%m-%Y %T) ] Future backup size $backup_size bytes" | tee -a "$LOG_FILE"

available_space=$(df --block-size=1 "$BACKUP_PATH" | awk 'NR==2 {print $4}')
echo "[ $(date +%d-%m-%Y %T) ] Available space $available_space bytes" | tee -a "$LOG_FILE"

if [[ $available_space -lt $backup_size ]]
then 
    echo "[ $(date +%d-%m-%Y %T) ] ERROR: Not enough space on disk. Required $backup_size bytes" | tee -a "$LOG_FILE"
    exit 1
fi

pg_dump -h "$DB_HOST" -U "$DB_USER" -F t "$DB_BASE" 2>> "$LOG_FILE" | gzip > "$BACKUP_FILE"
if [[ $? -ne 0 ]] 
then
    echo "[ $(date +%d-%m-%Y %T) ] ERROR: Connection issue or SQL server error. Please check the log file" | tee -a "$LOG_FILE"
    exit 1
else 
    echo "[ $(date +%d-%m-%Y %T) ] Complete successfully to $BACKUP_FILE" | tee -a "$LOG_FILE"
    exit 0


Команда для настройки автоматического запуска скрипта каждый день в 01:05 кроме сб и вск:
chmod +x /path/to/backup-sql.sh
crontab -e 
          5 1 * * 1-5 /path/to/backup-sql.sh /path/to/config