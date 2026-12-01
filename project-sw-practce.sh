USERID=$(id -u)
echo "user id is $USERID"

if [id -u -ne 0 ]
   then
       echo "please run as root previleges"
       exit 1
fi

dnf list installed mysql
if [ $? -ne 0 ]
   then 
   echo "mysql is not installed so...going to install"
   dnf install mysql -y
   if [ $? -ne 0 ]
      then
      echo "mysql installation is failure...please check"
   else
      echo "mysql is installed successfully"
   fi
      
else 
   echo "mysql is already installed"
fi              