#!/bin/bash

source ../config/app.conf

DATE=$(date +"%Y-%m-%d_%H-%M-%S")

mkdir -p "$RESTORE_DIR"
mkdir -p logs

echo "[$DATE] Starting restore..." >> "$LOG_FILE"

aws s3 sync "$SOURCE_DIR" "s3://$S3_BUCKET/backup" --region "$AWS_REGION" --endpoint-url "$AWS_ENDPOINT"


if [ $? -eq 0 ]; then
echo "[$DATE] Restore completed successfully" >> "$LOG_FILE"
else
echo "[$DATE] Restore failed" >> "$LOG_FILE"
fi
