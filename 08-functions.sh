USERID=$(id -u)
echo "user id is $USERID"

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
           echo "$2 installation is failure...please check"
        else
           echo "$2 is installed successfully"
    fi          
}

CHECK_ROOT

dnf list installed mysql
if [ $? -ne 0 ]
   then 
   echo "mysql is not installed so...going to install"
   dnf install mysqll -y
VALIDATE $1 "installing mysql"
   
  # if [ $? -ne 0 ]
  #    then
  #   echo "mysql installation is failure...please check"
  # else
  #    echo "mysql is installed successfully"
  # fi

else 
   echo "mysql is already installed"
fi              