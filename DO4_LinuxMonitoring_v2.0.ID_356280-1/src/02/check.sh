#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/time_check.sh"
source "$SCRIPT_DIR/log_work.sh"

check_input(){
    flag=true
    if [[ ! $1 =~ ^[a-zA-Z]{1,7}$ ]]; then
        echo "Третий параметр должен содержать 1-7 английских букв"
        time_finish
        echo "ERROR: Попытка создания директорий с длиной заданного алфавита более 7 символов ('$1') - $DATE_END" >> "$LOG_FILE"   
        flag=false
    elif [[ ! $2 =~ ^[a-zA-Z]{1,7}\.[a-zA-Z]{1,3}$ ]]; then
        echo "Второй параметр должен быть в формате: имя(1-7 букв).расширение(1-3 буквы)"
        time_finish
        echo "ERROR: Попытка создания файлов с длиной заданного алфавита более 7 символов для названия и/или более 3 символов для расширения ('$2') - $DATE_END" >> "$LOG_FILE"
        flag=false
    elif [[ ! $3 =~ ^[0-9]+Mb$ ]] || [[ ! ${3%Mb} =~ ^([1-9]|[1-9][0-9]|100)$ ]]; then
        echo "Шестой параметр должен быть в диапазоне 1-100Mb"
        time_finish
        echo "ERROR: Запуск скрипта с неправильным значением размера созданных файлов ('$3') - $DATE_END" >> "$LOG_FILE"
        flag=false
    elif [[ "$PWD" =~ /bin(/|$) || "$PWD" =~ /sbin(/|$) || "$PWD" == "//" ]]; then
        echo "Здесь нельзя создавать файлы!"
        time_finish
        echo "WARNING: Попытка замусорить системные директории - $DATE_END" >> "$LOG_FILE"
        flag=false
    fi
        if [ "$flag" = "true" ]; then
            return 0
        else
            return 1
        fi
}

check_free_space() {
    local free=$(df -k / | awk 'NR==2 {print $4}')
    local threshold=$((1 * 1024 * 1024))
    if [ "$free" -le "$threshold" ]; then
        echo "На файловой системе осталось меньше 1GB свободного места"
        time_finish
        echo "ERROR: Пространства на устройстве недостаточно ('$free_kb' KB) - $DATE_END" >> "$LOG_FILE"
        time_log
        exit 1
    fi
}