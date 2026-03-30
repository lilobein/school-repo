#!/bin/bash

source clean.sh

if [ $# -ne 1 ]; then
     read -p "Введите 1 параметр: " var
else var=$1
fi

if [ $var -eq 1 ]; then
    echo "Вы выбрали вариант удаления по лог-файлу."
    clean_by_log
elif [ $var -eq 2 ]; then
    echo "Вы выбрали вариант удаления по дате и времени."
    clean_in_time
elif [ $var -eq 3 ]; then
    echo "Вы выбрали вариант удаления по маске"
    clean_by_mask
else 
    echo "Неправильный параметр, выберите от 1 до 3".
    exit 1
fi
