#!/bin/bash
DIR="${1:-.}"
if [ ! -d "$DIR" ]; then
    echo "Ошибка: '$DIR' не является каталогом" >&2
    exit 1
fi
echo "Каталог: $DIR"
echo "Дата: $(date '+%Y-%m-%d %H:%M:%S')"
COUNT=$(find "$DIR" -maxdepth 1 -type f | wc -l)
echo "Число файлов: $COUNT"

