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
cd ~
# Создание файлика скрипта, вставляем его в код
cat > log_archiver.sh << 'EOF'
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
EOF

#Получаем исполняемый скрипт
chmod +x log_archiver.sh
#Создание папки и файлов-имитации логов
mkdir -p ~/demo_logs
echo "новый лог" > ~/demo_logs/app.log
echo "старенький лог" > ~/demo_logs/old_server.log
echo "ещё постарше" > ~/demo_logs/error_10days.log
#Меняем дату изменения старых файлов на 10 дней назад
touch -t 202604301200 ~/demo_logs/old_server.log
touch -t 202604301200 ~/demo_logs/error_10days.log
#Запуск скрипта
./log_archiver.sh ~/demo_logs
#Проверочка содержимого архива
tar -tzf logs_backup_$(date +%Y%m%d).tar.gz
# Смотрим список файлов внутри архива
$ tar -tzf logs_backup_20260510.tar.gz
/tmp/demo_logs/error_old.log
/tmp/demo_logs/server_10days.log
# Проверяем, что архив существует и занимает место
$ ls -lh logs_backup_20260510.tar.gz
-rw-rw-r-- 1 student student 228 2026-05-10 14:25 logs_backup_20260510.tar.gz
# Убеждаемся, что исходные файлы остались на месте (скрипт не удаляет логи)
$ ls -l --time-style=long-iso /tmp/demo_logs/
итого 16
-rw-rw-r-- 1 student student 12 2026-04-30 12:00 error_old.log
-rw-rw-r-- 1 student student 12 2026-04-30 12:00 server_10days.log
-rw-rw-r-- 1 student student 11 2026-05-10 14:20 app.log
-rw-rw-r-- 1 student student 13 2026-05-10 14:20 config.txt
# Смотрим список файлов внутри архива
$ tar -tzf logs_backup_20260510.tar.gz
tar -tzf logs_backup_20260510.tar.gz
# Проверяем, что архив существует и занимает место
# Смотрим список файлов внутри архива
# Убеждаемся, что исходные файлы остались на месте (скрипт не удаляет логи)
ls -l --time-style=long-iso /tmp/demo_logs/
cd
git init
git add .
git status
git commit -m "Code"
git config --global user.email "olgazakamskova5@gmail.com"
git commit -m "Code"
git remote add origin https://github.com/teslik-web/laba_6.git
git push -u origin master
git remote add origin git@github.com:teslik-web/laba_6.git
git push -u origin main
git push -u origin master
git remote set-url origin https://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@github.com/teslik-web/laba_6.git
git push -u origin master
git remote add origin git@github.com:teslik-web/laba_6.git
git push -u origin master
cmdkey /delete:git:https://github.com && git push -u origin master
echo "url=https://github.com" | git credential reject
git remote add origin https://github.com/teslik-web/laba_6.git
git push -u origin master
cd
git init
git add .
git status
git commit -m "Code"
git remote add origin https://github.com/teslik-web/laba_6_3.git
git push -u origin master
cd ~
# Создание файлика скрипта, вставляем его в код
cat > log_archiver.sh << 'EOF'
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
EOF

#Получаем исполняемый скрипт
chmod +x log_archiver.sh
#Создание папки и файлов-имитации логов
mkdir -p ~/demo_logs
echo "новый лог" > ~/demo_logs/app.log
echo "старенький лог" > ~/demo_logs/old_server.log
echo "ещё постарше" > ~/demo_logs/error_10days.log
#Меняем дату изменения старых файлов на 10 дней назад
touch -t 202604301200 ~/demo_logs/old_server.log
touch -t 202604301200 ~/demo_logs/error_10days.log
#Запуск скрипта
./log_archiver.sh ~/demo_logs
#Проверочка содержимого архива
tar -tzf logs_backup_$(date +%Y%m%d).tar.gz
# Смотрим список файлов внутри архива
$ tar -tzf logs_backup_20260510.tar.gz
/tmp/demo_logs/error_old.log
/tmp/demo_logs/server_10days.log
# Проверяем, что архив существует и занимает место
# Смотрим список файлов внутри архива
# Убеждаемся, что исходные файлы остались на месте (скрипт не удаляет логи)
ls -l --time-style=long-iso /tmp/demo_logs/
cd
git init
git add .
git status
git commit -m "Code"
git remote add origin https://github.com/teslik-web/laba_6.git
# Удалить все сохранённые данные для GitHub
cmdkey /delete:git:https://github.com
# Или удалить конкретный репозиторий
cmdkey /delete:git:https://github.com/teslik-web/laba_6.git
# Удалить сохранённые данные и отключить сохранение
rm -f ~/.git-credentials && git config --global --unset credential.helper
git push -u origin master
# Временно отключить все credential helpers
export GIT_ASKPASS=echo
git push -u origin master
# Затем вернуть обратно
unset GIT_ASKPASS
# Это заставит Git запросить данные
git push https://github.com/teslik-web/laba_6.git master
git remote set-url origin https://teslik-web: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@github.com/teslik-web/laba_6.git
git push -u origin master
# Установка (если pip установлен)
pip install git-filter-repo
# Абсолютно безопасно удалит файл .bash_history из всей истории
git filter-repo --path .bash_history --invert-paths
git remote set-url origin https://teslik-web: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@github.com/teslik-web/laba_6.git
git push -u origin master
pip install git-filter-repo
sudo apt install git-filter-repo
sudo apt install python3-pip
wsl --list --all
