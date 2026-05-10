$ mkdir -p /tmp/demo_logs
$ echo "Текущий лог" > /tmp/demo_logs/app.log
$ echo "Старый лог 1" > /tmp/demo_logs/server_10days.log
$ echo "Старый лог 2" > /tmp/demo_logs/error_old.log
$ echo "Это не лог" > /tmp/demo_logs/config.txt
# Устанавливаем время изменения файлов (строго > 7 дней)
$ touch -t 202604301200 /tmp/demo_logs/server_10days.log
$ touch -t 202604301200 /tmp/demo_logs/error_old.log
# Проверяем файлы и их даты
$ ls -l --time-style=long-iso /tmp/demo_logs/
итого 16
-rw-rw-r-- 1 student student 12 2026-04-30 12:00 error_old.log
-rw-rw-r-- 1 student student 12 2026-04-30 12:00 server_10days.log
-rw-rw-r-- 1 student student 11 2026-05-10 14:20 app.log
-rw-rw-r-- 1 student student 13 2026-05-10 14:20 config.txt
sudo apt update && sudo apt upgrade
