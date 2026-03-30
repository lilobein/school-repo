#!/bin/bash

source ./color_functions.sh
source ./system_info.sh

if [ $# -eq 4 ]; then 
    original_params=("$@")
    
    while true; do
        for i in 1 2 3 4
        do
            if [[ ! $(eval echo \$$i) =~ ^-?[0-9]+$ ]]; then
                echo "Parameters must be numbers"
                exit 1
            fi
        done

        for i in 1 2 3 4
        do
            if [ "$(eval echo \$$i)" -lt 1 ] || [ " $(eval echo \$$i)" -gt 6 ]; then
                echo "Parameters must be between 1 and 6"
                exit 1
            fi
        done

        if [ $1 -eq $2 ] || [ $3 -eq $4 ]; then
            echo "The colors in the same column shouldn't match"
            echo "Run the script again"
            echo "Please enter 4 new parameters:"
            read -r -a new_params
            if [ ${#new_params[@]} -ne 4 ]; then
                echo "Error: Input 4 parameters"
                exit 1
            fi
            set -- "${new_params[@]}"
            continue
        else
            break
        fi
    done

    color_bg_name=$(baground_color $1)
    color_line_name=$(line_color $2)     
    color_bg_command=$(baground_color $3)
    color_line_comand=$(line_color $4)

    display_system_info $color_bg_name $color_line_name $color_bg_command $color_line_comand

else 
    echo "Input 4 parameters"
fi
