#!/bin/bash


check_date(){
    if [[ ! "$1" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]] || [[ ! "$2" =~ ^[0-9]{2}:[0-9]{2}$ ]]; then
        echo "Invalid fisrt date input, try again."
        exit 1
    elif [[ ! "$3" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]] || [[ ! "$4" =~ ^[0-9]{2}:[0-9]{2}$ ]]; then
        echo "Invalid second date input, try again."
        exit 1
    elif ! date -d "$1 $2" &>/dev/null || ! date -d "$3 $4" &>/dev/null; then 
        echo "Invalid data, try again."
        exit 1
    fi
}

