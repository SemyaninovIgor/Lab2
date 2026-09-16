#!/bin/bash
USER_NAME=$(whoami)
echo "Пользователь: $USER_NAME"
echo "Список процессов:"
ps -u "$USER_NAME" -o pid=,ppid=,stat=,cmd=
echo "Количество процессов:"
ps -u "$USER_NAME" -o pid= | wc -l
