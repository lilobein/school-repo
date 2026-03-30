#!/bin/bash

source log_work.sh

check_input(){
    flag=true
    if [ -z "$1" ]; then
        flag=false
        echo "Path cannot be empty"
        echo "ERROR: Попытка запуска скрипта с пустой строкой - $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE"
    elif [ ! -d "$1" ]; then
        flag=false
        echo "Directory doesn't exist '$1'"
        echo "ERROR: Попытка запуска скрипта с несуществующей директорией ('$1') - $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE"
    elif [ ! -w "$1" ]; then
        flag=false
        echo "No write permission for path '$1'"
        echo "ERROR: Попытка запуска скрипта с пустой директорией ('$1') - $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE"
    elif [[ ! $2 =~ ^-?[0-9]+$ ]]; then
        flag=false
        echo "Second parameter must be a number."
        echo "ERROR: Попытка создания директорий с нечисловым значением в качестве второго параметра ('$2') - $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE"
    elif [[ ! $3 =~ ^[a-zA-Z]{1,7}$ ]]; then
        echo "Third parameter must be 1-7 English letters"
        echo "ERROR: Попытка создания директорий с длиной заданного алфавита более 7 символов ('$3') - $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE"     
        flag=false
    elif [[ ! $5 =~ ^[a-zA-Z]{1,7}\.[a-zA-Z]{1,3}$ ]]; then
        echo "Fifth parameter must be: name(1-7 letters).extension(1-3 letters)"
        echo "ERROR: Попытка создания файлов с длиной заданного алфавита более 7 символов для названия и/или более 3 символов для расширения ('$5') - $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE"
        flag=false
    elif [[ ! $6 =~ ^[0-9]+kb$ ]] || [[ ! ${6%kb} =~ ^([1-9]|[1-9][0-9]|100)$ ]]; then
        echo "Sixth parameter must be 1-100kb"
        echo "ERROR: Запуск скрипта с неправильным значением размера созданных файлов ('$6') - $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE"
        flag=false
    fi
    if [ "$flag" = "true" ]; then
        return 0
    else
        return 1
    fi
}

check_free_space() {
    local free_space_kb
    free_space_kb=$(df / | awk 'NR==2 {print $4}')
    if [ "$free_space_kb" -le 1048576 ]; then
        echo "Less than 1GB free space remaining on root filesystem"
        echo "ERROR: Пространства на устройстве недостаточно для выполнения работы скрипта ('$free_space_kb') - $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE"
        echo -n "INFO: Работа скрипта завершена - $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE"
        exit 1
    fi
}
