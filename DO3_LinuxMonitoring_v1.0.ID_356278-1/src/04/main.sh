#!/bin/bash

source ./color_functions.sh
source ./system_info.sh

column1_b=1
column1_f=6
column2_b=1
column2_f=6

default_column1_b=true
default_column1_f=true
default_column2_b=true
default_column2_f=true

if [ -f color.conf ]; then
    source color.conf
    
    if [ -n "${column1_background+x}" ]; then
        column1_b=$column1_background
        default_column1_b=false
    fi
    if [ -n "${column1_font_color+x}" ]; then
        column1_f=$column1_font_color
        default_column1_f=false
    fi
    if [ -n "${column2_background+x}" ]; then
        column2_b=$column2_background
        default_column2_b=false
    fi
    if [ -n "${column2_font_color+x}" ]; then
        column2_f=$column2_font_color
        default_column2_f=false
    fi
fi

column1_back=$(baground_color $column1_b)
column1_font=$(line_color $column1_f)
column2_back=$(baground_color $column2_b)
column2_font=$(line_color $column2_f)

display_system_info $column1_back $column1_font $column2_back $column2_font

if [ "$default_column1_b" = true ]; then
    column1_b_c="default (white)"
else
    column1_b_c=$(color_name $column1_b)
fi

if [ "$default_column1_f" = true ]; then
    column1_f_c="default (black)"
else
    column1_f_c=$(color_name $column1_f)
fi

if [ "$default_column2_b" = true ]; then
    column2_b_c="default (white)"
else
    column2_b_c=$(color_name $column2_b)
fi

if [ "$default_column2_f" = true ]; then
    column2_f_c="default (black)"
else
    column2_f_c=$(color_name $column2_f)
fi

echo "Column 1 background = $column1_b ($column1_b_c)"
echo "Column 1 font color = $column1_f ($column1_f_c)"
echo "Column 2 background = $column2_b ($column2_b_c)"
echo "Column 2 font color = $column2_f ($column2_f_c)"
