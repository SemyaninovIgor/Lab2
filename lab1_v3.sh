#!/bin/bash
DIR="${1:-.}"
if [ ! -d "$DIR" ]; then
    echo "Ошибка: '$DIR' не является каталогом" >&2
    exit 1
fi
echo "Каталог: $DIR"
echo "Подкаталоги:"
SUBDIRS=$(find "$DIR" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' | sort)
if [ -z "$SUBDIRS" ]; then
    echo "(подкаталогов нет)"
else
    echo "$SUBDIRS"
fi

