#!/bin/bash

if [ ! -f "code-samples/DO" ]; then
    echo "There is nothing )"
    exit 1
fi

scp -P 2202 code-samples/DO deployer@10.0.2.25:/usr/local/bin

