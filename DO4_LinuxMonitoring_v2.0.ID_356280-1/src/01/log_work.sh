#!/bin/bash

LOG_FILE="script.log"

log_init(){
    touch "$LOG_FILE"
    echo "" >> "$LOG_FILE"
    echo "INFO: Запуск скрипта main.sh - $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE"
}