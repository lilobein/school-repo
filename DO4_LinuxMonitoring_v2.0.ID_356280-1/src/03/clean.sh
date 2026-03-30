#!/bin/bash

source check.sh

clean_in_time(){
    read -p "Введите время начала работы скрипта, засоряющего директории в формате ГГГГ-ММ-ДД ЧЧ:ММ : " date_start time_start
    read -p  "Введите время окончания работы скрипта, засоряющего директории в формате ГГГГ-ММ-ДД ЧЧ:ММ : " date_end time_end
    check_date $date_start $time_start $date_end $time_end
    find /mnt/d/Users/diana/Documents/ -type d -newermt "$date_start $time_start" ! -newermt "$date_end $time_end" -name "*_[0-9][0-9][0-9][0-9][0-9][0-9]" 2>/dev/null -exec rm -rf {} \;
    echo "Корневая/ые мусорная/ые папка/и удалена/ы, можете проверить результат."
}

clean_by_log(){
    path=../02/script.log
    if [ ! -f ../02/script.log ]; then
    echo "Файла лога не существует. Возможно, скрипт 02 не был запущен, удалять нечего."
    else 
        grep -A1 "INFO: Скрипт запущен" $path | grep "Создана директория" | sed "s/.*'\([^']*\)'.*/\1/" | while read dir; do
        if [ -d "$dir" ]; then
            echo "Удалена корневая мусорная директорию: $dir"
            rm -rf "$dir"
        else
            echo "Директория не найдена: $dir"
        fi
        done
        
    fi


}

clean_by_mask(){
    find / -type d -name  "*_[0-9][0-9][0-9][0-9][0-9][0-9]" 2>/dev/null -exec rm -rf {} \;
    echo "Удаление завершено."
}
