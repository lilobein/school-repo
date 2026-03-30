#!/bin/bash

log_check(){
    files=(../04/log_*.log)
    if [ ! -f "${files[0]}" ]; then
        echo "Логи не обнаружены, возможно скрипт по их созданию не был запущен."
        exit 1
    fi
}

code_sort(){ 
    awk '{print}' ../04/log_*.log | sort -k9 -n
}

uniq_ip(){
    awk '{print $1}' ../04/log_*.log | sort -u 
    count=$(awk '{print $1}' ../04/log_*.log | sort -u | wc -l)
    echo "Количество уникальных IP: $count"
}

error_show(){   
    awk '$9 ~ /^[45][0-9][0-9]$/ { print $0 }' ../04/log_*.log
    count=$(awk '$9 ~ /^[45][0-9][0-9]$/ { count++ } END { print count }' ../04/log_*.log)
    echo "Количество записей с кодом ошибок: $count"
}

uniq_ip_error(){
     awk '$9 ~ /^[45][0-9][0-9]$/ { print $1 }' ../04/log_*.log | sort -u
     count=$(awk '$9 ~ /^[45][0-9][0-9]$/ { print $1 }' ../04/log_*.log | sort -u | wc -l)
     echo "Количество уникальных IP с ошибками: $count"
}