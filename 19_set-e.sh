#!/bin/bash

log_floder="/var/log/shell-variables"
log_file="${log_floder}/${0}.log"

userId=$(id -u)
set -e
trap 'echo "Error at $LINENO", command: "$BASH_COMMAND"' ERR

if [ $userId -eq 0 ]; then
    echo "You are sudo user" 
else
    echo "Please take sudo access,After you run this commands" 
    exit 1
fi 

mkdir -p $log_floder

echo "Script Starting time: $(date +"%Y-%m-%d %H:%M:%S")" &>> $log_file

for package in $@
do 
    dnf list installed ${package}  &>> $log_file
    if [ $? -ne 0 ]; then
        echo "Installing is procedding....."
        dnf install ${package} -y
    else
        echo "${package} is already installed...." | tee -a $log_file
    fi
done

echo "Script Ending time: $(date +"%Y-%m-%d %H:%M:%S")" &>> $log_file