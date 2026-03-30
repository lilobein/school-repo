#!/bin/bash

source log_generation.sh

if [ $# -ne 0 ]; then 
    echo "Вы указали параметры к скрипту, но они не нужны и использованы не будут (｡◕‿◕｡)"
fi

date1=$(date +"%d%m%y")
date2=$(date +"%d%m%y" -d "2 day ago")
date3=$(date +"%d%m%y" -d "3 day ago")
date4=$(date +"%d%m%y" -d "4 day ago")
date5=$(date +"%d%m%y" -d "5 day ago")


logs_gen 5 "log_"$date5".log"
logs_gen 4 "log_"$date4".log"
logs_gen 3 "log_"$date3".log"
logs_gen 2 "log_"$date2".log"
logs_gen 0 "log_"$date1".log"

