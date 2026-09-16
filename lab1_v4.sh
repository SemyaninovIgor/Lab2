#!/bin/bash
FILE="$1"
if [ -z "$FILE" ]; then
    echo "Использование: $0 <файл>" >&2
    exit 1
fi
if [ ! -f "$FILE" ]; then
    echo "Ошибка: '$FILE' не является обычным файлом" >&2
    exit 1
fi
echo "Файл: $FILE"
echo "Дамп (hex):"
od -Ax -tx1z -v "$FILE"
echo "Пользователь: $(whoami)"
echo "Дата: $(date '+%Y-%m-%d %H:%M:%S')"

