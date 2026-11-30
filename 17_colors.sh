#!/bin/bash

#!/bin/bash

userId=$(id -u)
log_floder="/var/log/shell-variables"
log_file="${log_floder}/${0}.log"

R="\e[31m"
Y="\e[33m"
G="\e[32m"
N="\e[0m"

if [ $userId -eq 0 ]; then
    echo "You are sudo user" 
else
    echo "Please take sudo access,After you run this commands" 
    exit 1
fi 

mkdir -p $log_floder

echo "Script Starting time: $(date +"%Y-%m-%d %H:%M:%S")" &>> $log_file


validation(){
    if [ ${1} -ne 0 ]; then
        echo -e "${2} not ${R}successfull${N}....." | tee -a $log_file
        exit 1
    else
        echo -e "${2} ${G}successfull${N}...." | tee -a $log_file
    fi
}

for package in $@
do 
    dnf list installed ${package}  &>> $log_file
    if [ $? -ne 0 ]; then
        echo -e "Installing is ${Y}procedding${N}......"
        dnf install ${package} -y
        validation $? "${package} installation" &>> $log_file
    else
        echo -e "${package} is already ${G}installed${N}...." | tee -a $log_file
    fi
done

echo "Script Ending time: $(date +"%Y-%m-%d %H:%M:%S")" &>> $log_file