#!/bin/bash

# バックアップ元ディレクトリ
SOURCE_DIR="/home/user/documents"

# バックアップ先ディレクトリ
DEST_DIR="/mnt/backup_drive/daily_backups"

# タイムスタンプ (例: 20250101_1030)
TIMESTAMP=$(date +%Y%m%d_%H%M)

# バックアップファイル名
BACKUP_FILE="docs_backup_$TIMESTAMP.tar.gz"

echo "Starting backup of $SOURCE_DIR to $DEST_DIR/$BACKUP_FILE"

# バックアップ先ディレクトリが存在しない場合は作成
mkdir -p "$DEST_DIR"

# tarコマンドでディレクトリを圧縮してバックアップ
tar -czf "$DEST_DIR/$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"

if [ $? -eq 0 ]; then
  echo "Backup successful: $DEST_DIR/$BACKUP_FILE"
else
  echo "Backup failed!"
fi