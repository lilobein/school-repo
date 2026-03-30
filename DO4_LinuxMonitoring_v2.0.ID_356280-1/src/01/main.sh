#!/bin/bash

source name_generic.sh
source check.sh
source log_work.sh

log_init
if [ $# -ne 6 ]; then
    echo "Invalid input: please enter 6 parameters"
    echo "WARNING: Попытка запуска скрипта с количеством параметров не равным 6" >> "$LOG_FILE"
    echo -n "INFO: Работа скрипта завершена - $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE"
    exit 1
fi

if ! check_input "$1" "$2" "$3" "$4" "$5" "$6"; then
    echo -n "INFO: Работа скрипта завершена - $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE"
    exit 1
fi

check_free_space
declare -a names=()
path="$1"
current_path="$path"
for ((i=1; i<=$2; i++)); do  
    check_free_space
    while true; do
        name_fold=$(name_gener "$3")
        if [[ ! " ${names[@]} " =~ " ${name_fold} " ]]; then
            names+=("$name_fold")
            break
        fi
    done
    current_path="$current_path/$name_fold"
    echo "INFO: Создана директория '$current_path' - $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE"
    mkdir -p "$current_path"
    declare -a file_names=()
    for ((k=1; k<=$4; k++)); do
        check_free_space
        while true; do
            name_file=$(file_name_gener "$5")
            if [[ ! " ${file_names[@]} " =~ " ${name_file} " ]]; then
                file_names+=("$name_file")
                break
            fi
        done
        size_kb=${6%kb}
        dd if=/dev/zero of="$current_path/$name_file" bs=1K count=$size_kb status=none
        echo "INFO: Создан файл '$current_path/$name_file' с размером "$size_kb"K - $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE"
        check_free_space   
    done
done
echo -n "INFO: Работа скрипта завершена - $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE"
