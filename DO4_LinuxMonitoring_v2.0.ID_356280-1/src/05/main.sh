#!/bin/bash

source show.sh

if  [ $# -ne 1 ]; then
    echo "Необходимо ввести 1 параметр"
elif [[ ! $1 =~ ^[0-9]+$ ]]; then
    echo "Ошибка: '$1' не является числом"
elif [ $1 -eq 1 ]; then
    log_check
    code_sort
elif [ $1 -eq 2 ]; then
    log_check
    uniq_ip
elif [  $1 -eq 3 ]; then
    log_check
    error_show
elif [ $1 -eq 4 ]; then
    log_check
    uniq_ip_error
else echo "Ввод неправильного параметра, введите число 1-4"
fi