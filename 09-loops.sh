#!/bin/bash

#this is for loop syntax with example
#for i in {0..10}
#do
#  echo "$i"
#done


USERID=$(id -u)
echo "user id is $USERID"

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"


CHECK_ROOT(){
if [ $USERID -ne 0 ]
   then
       echo "please run as root previleges"
       exit 1
fi
}


VALIDATE(){

    if [ $1 -ne 0 ]
       then 
           echo -e "$2 is $R failed...$N please check"
        else
           echo -e "$2 is...$G success"
    fi          
}

CHECK_ROOT

for package in $@
do
    
    dnf list installed $package
    if [ $? -ne 0 ] 
     then 
           echo -e "$Y  $package is not installed so...going to install"
           dnf install $package -y
           VALIDATE $? "installing $package" 
    else
           echo -e "$G $package is already installed $N"
    fi       
done