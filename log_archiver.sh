#!/bin/bash

if [[ $# -ne 1 ]]; then
    echo "Использование: $(basename "$0") <путь_к_директории>"
    exit 1
fi

TARGET_DIR="$1"

if [[ ! -d "$TARGET_DIR" ]]; then
    echo "ОШИБОЧКА: Директория '$TARGET_DIR' не найдена." >&2
    exit 1
fi

CURRENT_DATE=$(date +"%Y%m%d")
ARCHIVE_NAME="logs_backup_${CURRENT_DATE}.tar.gz"
ARCHIVE_PATH="./${ARCHIVE_NAME}"

TEMP_FILE_LIST=$(mktemp) || { echo "ОШИБОЧКА: Не удалось создать временный файл." >&2; exit 1; }
trap 'rm -f "$TEMP_FILE_LIST"' EXIT

if ! find "$TARGET_DIR" -type f -name "*.log" -mtime +7 -print0 > "$TEMP_FILE_LIST"; then
    echo "ОШИБОЧКА: Ошибка при поиске файлов." >&2
    exit 1
fi

if [[ ! -s "$TEMP_FILE_LIST" ]]; then
    echo "ИНФО: Файлы .log старше 7 дней не найдены. Архив не создан."
    exit 0
fi

echo "ИНФО: Найдены старые логи. Создание архива '$ARCHIVE_NAME'..."

if tar -czf "$ARCHIVE_PATH" --null -T "$TEMP_FILE_LIST"; then
    echo "НИШТЯК: Архив '$ARCHIVE_NAME' успешно создан."
    echo "Размер: $(du -h "$ARCHIVE_PATH" | cut -f1)"
else
    echo "ОШИБОЧКА: Не удалось создать архив." >&2
    exit 1
fi
