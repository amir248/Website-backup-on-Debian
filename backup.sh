#!/bin/bash

# Папка с сайтом
SOURCE="/var/www/node"

# Папка для хранения бэкапов
DEST="/var/www/backups/node"

# Имя файла с датой
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
FILENAME="node_backup_$DATE.tar.gz"

# Создаём папку для бэкапов, если нет
mkdir -p "$DEST"

# Архивируем сайт
tar -czf "$DEST/$FILENAME" "$SOURCE"

# (опционально) удаляем бэкапы старше 7 дней
find "$DEST" -type f -name "node_backup_*.tar.gz" -mtime +7 -exec rm {} \;

echo "✅ Бэкап создан: $DEST/$FILENAME"

