#!/bin/bash

save_to_file() {
    DATE_FOR_FILE=$(date "+%d_%m_%Y_%H_%M_%S")
    touch "$DATE_FOR_FILE.status"
    
    {
        echo "HOSTNAME = $HOSTNAME"
        echo "TIMEZONE = $TIMEZONE"
        echo "USER = $USER"
        echo "OS = $OS"
        echo "DATE = $DATE"
        echo "UPTIME = $UPTIME"
        echo "UPTIME_SEC = $UPTIME_SEC"
        echo "IP = $IP"
        echo "MASK = $MASK"
        echo "GATEWAY = $GATEWAY"
        echo "RAM_TOTAL = $RAM_TOTAL"
        echo "RAM_USED = $RAM_USED"
        echo "RAM_FREE = $RAM_FREE"
        echo "SPACE_ROOT = $SPACE_ROOT"
        echo "SPACE_ROOT_USED = $SPACE_ROOT_USED"
        echo -n "SPACE_ROOT_FREE = $SPACE_ROOT_FREE"
    } >> "$DATE_FOR_FILE.status"
    
    echo "Information saved to $DATE_FOR_FILE.status"
}