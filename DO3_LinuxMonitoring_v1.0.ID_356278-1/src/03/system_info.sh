#!/bin/bash

display_system_info() {
    local color_bg_name=$1
    local color_line_name=$2
    local color_bg_command=$3
    local color_line_comand=$4

    echo -e "${color_bg_name}${color_line_name}HOSTNAME\e[0m = ${color_bg_command}${color_line_comand}$HOSTNAME\e[0m"

    TIMEZONE=$(timedatectl | grep 'Time zone'| awk '{print $3" "$4" "$5}')
    echo -e "${color_bg_name}${color_line_name}TIMEZONE\e[0m = ${color_bg_command}${color_line_comand}$TIMEZONE\e[0m"

    USER=$(whoami)
    echo -e "${color_bg_name}${color_line_name}USER\e[0m = ${color_bg_command}${color_line_comand}$USER\e[0m"

    OS=$(source /etc/os-release && echo "$PRETTY_NAME")
    echo -e "${color_bg_name}${color_line_name}OS\e[0m = ${color_bg_command}${color_line_comand}$OS\e[0m"

    DATE=$(date  "+%d %B %Y %H:%M:%S")
    echo -e "${color_bg_name}${color_line_name}DATE\e[0m = ${color_bg_command}${color_line_comand}$DATE\e[0m"

    UPTIME=$(uptime -p)
    echo -e "${color_bg_name}${color_line_name}UPTIME\e[0m = ${color_bg_command}${color_line_comand}$UPTIME\e[0m"

    UPTIME_SEC=$(awk '{print $1}' /proc/uptime)
    echo -e "${color_bg_name}${color_line_name}UPTIME_SEC\e[0m = ${color_bg_command}${color_line_comand}$UPTIME_SEC\e[0m"

    IP=$(hostname -I | awk '{print $1}')
    echo -e "${color_bg_name}${color_line_name}IP\e[0m = ${color_bg_command}${color_line_comand}$IP\e[0m"

    MASK=$(ipcalc $IP | grep "Netmask" | awk '{print $2}')
    echo -e "${color_bg_name}${color_line_name}MASK\e[0m = ${color_bg_command}${color_line_comand}$MASK\e[0m"

    GATEWAY=$(ip r | grep 'default' | awk '{print $3}')
    echo -e "${color_bg_name}${color_line_name}GATEWAY\e[0m = ${color_bg_command}${color_line_comand}$GATEWAY\e[0m"

    RAM_TOTAL=$(free -b | awk 'NR==2{printf "%.3f GB", $2/1024/1024/1024}')
    echo -e "${color_bg_name}${color_line_name}RAM_TOTAL\e[0m = ${color_bg_command}${color_line_comand}$RAM_TOTAL\e[0m"

    RAM_USED=$(free -b | awk 'NR==2{printf "%.3f GB", $3/1024/1024/1024}')
    echo -e "${color_bg_name}${color_line_name}RAM_USED\e[0m = ${color_bg_command}${color_line_comand}$RAM_USED\e[0m"

    RAM_FREE=$(free -b | awk 'NR==2{printf "%.3f GB", $4/1024/1024/1024}')
    echo -e "${color_bg_name}${color_line_name}RAM_FREE\e[0m = ${color_bg_command}${color_line_comand}$RAM_FREE\e[0m"

    SPACE_ROOT=$(df -B1 | grep 'mapper' | awk '{printf "%0.2f MB", $2/1024/1024}')
    echo -e "${color_bg_name}${color_line_name}SPACE_ROOT\e[0m = ${color_bg_command}${color_line_comand}$SPACE_ROOT\e[0m"

    SPACE_ROOT_USED=$(df -B1 | grep 'mapper' | awk '{printf "%.2f MB", $3/1024/1024}')
    echo -e "${color_bg_name}${color_line_name}SPACE_ROOT_USED\e[0m = ${color_bg_command}${color_line_comand}$SPACE_ROOT_USED\e[0m"

    SPACE_ROOT_FREE=$(df -B1 | grep 'mapper' | awk '{printf "%.2f MB", $4/1024/1024}')
    echo -e "${color_bg_name}${color_line_name}SPACE_ROOT_FREE\e[0m = ${color_bg_command}${color_line_comand}$SPACE_ROOT_FREE\e[0m"
}