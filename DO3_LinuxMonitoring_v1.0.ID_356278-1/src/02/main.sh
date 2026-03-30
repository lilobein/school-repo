#!/bin/bash

source ./system_info.sh
source ./file_operations.sh

get_system_info

read -p "Should I put this in file? (Y/N): " answer
if [ "$answer" = 'y' ] || [ "$answer" = 'Y' ]; then
    save_to_file
fi