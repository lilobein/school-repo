#!/bin/bash


SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/time_check.sh"
source "$SCRIPT_DIR/log_work.sh"
source "$SCRIPT_DIR/name_generic.sh"
source "$SCRIPT_DIR/check.sh"


time_init
log_init
if [[ $# -ne 3 ]]; then
    time_finish
    echo "Неправильно! Введите три параметра."
    echo "WARNING: Попытка запуска скрипта с количеством параметров не равным 3 - $DATE_END" >> "$LOG_FILE"
    time_log
    exit 1
fi

if ! check_input "$1" "$2" "$3"; then
    time_log
    exit 1
fi

check_free_space
declare -a names=()
count_files_name=0
count_folders_name=0
path="$1"
current_path="$PWD"
count_folders=$(( $RANDOM % 100 + 1 ))
for ((i=1; i<=$count_folders; i++)); do 
    check_free_space 
    while true; do
        name_fold=$(name_gener "$1")
        if [[ ! " ${names[@]} " =~ " ${name_fold} " ]]; then
            names+=("$name_fold")
            break
        fi
    done
    current_path="$current_path/$name_fold"
    echo "INFO: Создана директория '$current_path' - $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE"
    mkdir -p "$current_path"
    count_folders_name=$((count_folders_name+1))
    declare -a file_names=()
    count_files=$(( $RANDOM % 7 + 1 ))
    for ((k=1; k<=$count_files; k++)); do
        check_free_space
        while true; do
            name_file=$(file_name_gener "$2")
            if [[ ! " ${file_names[@]} " =~ " ${name_file} " ]]; then
                file_names+=("$name_file")
                break
            fi
        done
        size_mb=${3%Mb}
        dd if=/dev/zero of="$current_path/$name_file" bs=1M count=$size_mb status=none
        echo "INFO: Создан файл '$current_path/$name_file' с размером "$size_mb"Mb - $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE"
        count_files_name=$((count_files_name+1))
        check_free_space   
    done
done
echo "Всего создано $count_folders_name директорий"
echo "Всего создано $count_folders_name директорий" >> $LOG_FILE
echo "Всего создано $count_files_name файлов"
echo "Всего создано $count_files_name файлов" >> $LOG_FILE
time_finish
time_log
