#!/bin/bash



log_folder="/var/log/shell-script"
script_name=$(echo $0 | cut -d "." -f1)
time_stamp=$(date +%Y-%m-%d-%H-%M-%S)
log_file="$log_folder/$script_name-$time_stamp.log"
mkdir -p $log_folder




USERID=$(id -u)
#echo "user id is $USERID"

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"


CHECK_ROOT(){
if [ $USERID -ne 0 ]
   then
       echo "please run as root previleges"| tee -a $log_file
       exit 1
fi
}



VALIDATE(){

    if [ $1 -ne 0 ]
       then 
           echo -e "$2 is $R failed...$N please check" | tee -a $log_file
        else
           echo -e "$2 is...$G success" | tee -a $log_file
    fi          
}

USAGE(){

    echo -e "$R USAGE:: sudo 09-loops.sh pack1 pack2"
}

if [ $# -eq 0 ]
    then 
        USAGE
    fi 

echo "script started executing at $(date)" | tee -a $log_file

CHECK_ROOT

for package in $@ 
do
    
    dnf list installed $package &>>$package
    if [ $? -ne 0 ] 
     then 
           echo -e "$Y  $package is not installed so...going to install" | tee -a $log_file
           dnf install $package -y | tee -a $log_file
           VALIDATE $? "installing $package" 
    else
           echo -e "$G $package is already installed $N nothing to do" | tee -a $log_file
    fi       
done