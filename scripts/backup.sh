#!/bin/bash

source ../config/app.conf

DATE=$(date +"%Y-%m-%d_%H-%M-%S")

mkdir -p logs

echo "[$DATE] Starting backup..." >> "$LOG_FILE"

aws s3 sync "$SOURCE_DIR" "s3://$S3_BUCKET/backup" --region "$AWS_REGION" --endpoint-url "$AWS_ENDPOINT"

if [ $? -eq 0 ]; then
echo "[$DATE] Backup completed successfully" >> "$LOG_FILE"
else
echo "[$DATE] Backup failed" >> "$LOG_FILE"
fi
