#!/bin/bash

DB_PATH="/var/www/cri-study-linux-web-app/src/cri_study/app.db"
S3_BUCKET="${s3_backup_bucket}"
S3_KEY="${s3_backup_key}"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

sudo systemctl stop fastapi_app
aws s3 cp $DB_PATH s3://$${S3_BUCKET}/$${S3_KEY}app.db.$${TIMESTAMP}
sudo systemctl start fastapi_app
