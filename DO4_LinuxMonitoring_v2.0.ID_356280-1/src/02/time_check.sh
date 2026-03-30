#!/bin/bash

TIME_START=""
DATE_START=""
DATE_END=""
TIME_END=""

time_init(){
    echo " "
    echo "INFO: Скрипт запущен - $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE"
    TIME_START=$(date '+%s')
    DATE_START="$(date '+%Y-%m-%d %H:%M:%S')"
}


time_finish(){
    TIME_END=$(date '+%s')
    DATE_END="$(date '+%Y-%m-%d %H:%M:%S')"
}

time_log(){
    work_time=$(expr $TIME_END - $TIME_START)
    echo "INFO: Работа скрипта завершена - $DATE_END" >> "$LOG_FILE"
    echo -n "INFO: Общее время работы скрипта - ${work_time} секунд" >> "$LOG_FILE"
    echo "Начало работы скрипта - $DATE_START"
    echo "Завершение работы скрипта - $DATE_END"
    echo "Время работы скрипта - ${work_time} секунд/ы"
}