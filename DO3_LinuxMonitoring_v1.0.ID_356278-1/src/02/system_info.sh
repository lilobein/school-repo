#!/bin/bash

get_system_info() {
    echo "HOSTNAME = $HOSTNAME"

    TIMEZONE=$(timedatectl | grep 'Time zone'| awk '{print $3" "$4" "$5}')
    echo "TIMEZONE = $TIMEZONE"

    USER=$(whoami)
    echo "USER = $USER"

    OS=$(source /etc/os-release && echo "$PRETTY_NAME")
    echo "OS = $OS"

    DATE=$(date "+%d %B %Y %H:%M:%S")
    echo "DATE = $DATE"

    UPTIME=$(uptime -p)
    echo "UPTIME = $UPTIME"

    UPTIME_SEC=$(awk '{print $1}' /proc/uptime)
    echo "UPTIME_SEC = $UPTIME_SEC"

    IP=$(hostname -I | awk '{print $1}')
    echo "IP = $IP"

    MASK=$(ipcalc "$IP" | grep "Netmask" | awk '{print $2}')
    echo "MASK = $MASK"

    GATEWAY=$(ip r | grep 'default' | awk '{print $3}')
    echo "GATEWAY = $GATEWAY"

    RAM_TOTAL=$(free -b | awk 'NR==2{printf "%.3f GB", $2/1024/1024/1024}')
    echo "RAM_TOTAL = $RAM_TOTAL"

    RAM_USED=$(free -b | awk 'NR==2{printf "%.3f GB", $3/1024/1024/1024}')
    echo "RAM_USED = $RAM_USED"

    RAM_FREE=$(free -b | awk 'NR==2{printf "%.3f GB", $4/1024/1024/1024}')
    echo "RAM_FREE = $RAM_FREE"

    SPACE_ROOT=$(df -B1 | grep 'mapper' | awk '{printf "%0.2f MB", $2/1024/1024}')
    echo "SPACE_ROOT = $SPACE_ROOT"

    SPACE_ROOT_USED=$(df -B1 | grep 'mapper' | awk '{printf "%.2f MB", $3/1024/1024}')
    echo "SPACE_ROOT_USED = $SPACE_ROOT_USED"

    SPACE_ROOT_FREE=$(df -B1 | grep 'mapper' | awk '{printf "%.2f MB", $4/1024/1024}')
    echo "SPACE_ROOT_FREE = $SPACE_ROOT_FREE"
}