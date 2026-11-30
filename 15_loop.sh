log_floder="/var/log/shell-variables"
log_file="${log_floder}/${0}.log"

userId=$(id -u)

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
    if [ $? -ne 0 ]; then
        dnf install ${package} -y
        validation $? "nginx installation" &>> $log_file
    fi
done

validation(){
    if [ ${1} -ne 0 ]; then
        echo "${2} not successfull....." | tee -a $log_file
        exit 1
    else
        echo "${2} successfull..." | tee -a $log_file
    fi
}



echo "Script Ending time: $(date +"%Y-%m-%d %H:%M:%S")" &>> $log_file
