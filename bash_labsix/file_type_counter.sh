#!/bin/bash

show_help() {
    echo "Использование: $0 <директория>"
    echo "Пример: $0 /home/user/documents"
    echo "Подсчитывает количество файлов каждого типа (расширения) рекурсивно."
    echo "Регистр расширений игнорируется (.TXT и .txt считаются одинаковыми)."
    echo "Файлы без расширения учитываются как 'no_extension'."
}

if [ $# -ne 1 ]; then
    echo "ОШИБКА: Неверное количество аргументов." >&2
    show_help
    exit 1
fi

TARGET_DIR="$1"

if [ ! -d "$TARGET_DIR" ]; then
    echo "ОШИБКА: Директория '$TARGET_DIR' не существует или недоступна." >&2
    exit 1
fi

if [ ! -r "$TARGET_DIR" ]; then
    echo "ОШИБКА: Недостаточно прав для чтения директории '$TARGET_DIR'." >&2
    exit 1
fi

declare -A extension_counts

traverse_directory() {
    local current_dir="$1"
    local item
    
    while IFS= read -r -d '' item; do
        if [ -f "$item" ]; then
            local filename=$(basename "$item")
            
            local extension="${filename##*.}"
            
            if [[ "$filename" == "$extension" ]] || [[ "$filename" =~ ^\.[^.]*$ ]]; then
                extension="no_extension"
            fi
            
            extension=$(echo "$extension" | tr '[:upper:]' '[:lower:]')
            
            ((extension_counts["$extension"]++))
        fi
    done < <(find "$current_dir" -type f -print0 2>/dev/null)
    
    if [ $? -ne 0 ]; then
        echo "ПРЕДУПРЕЖДЕНИЕ: При обходе директории возникли ошибки." >&2
    fi
}

echo "Анализ директории: $TARGET_DIR"
traverse_directory "$TARGET_DIR"

if [ ${#extension_counts[@]} -eq 0 ]; then
    echo "В указанной директории не найдено ни одного файла."
    exit 0
fi

echo ""
echo "=== СТАТИСТИКА ПО РАСШИРЕНИЯМ ==="
echo "Расширение       | Количество"
echo "-----------------|-----------"

for ext in "${!extension_counts[@]}"; do
    echo "${extension_counts["$ext"]}|$ext"
done | sort -t'|' -k1 -rn | while IFS='|' read count ext; do
    printf "%-16s | %s\n" "$ext" "$count"
done

echo ""
echo "Итого различных типов: ${#extension_counts[@]}"
