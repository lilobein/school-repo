#!/bin/bash

if [ $# -ne 1 ]
  then
    echo "Invalid input message: you need input string"
    exit 1
fi

if [[ $1 =~ ^-?[0-9]*\.?[0-9]+$ ]] || [[ $1 =~ ^-?[0-9]+$ ]]; then
    echo "Invalid input: number"
    exit 1
else 
    echo "$1"
fi