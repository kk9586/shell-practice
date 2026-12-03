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

for package in $@
do
    dnf list install $package
    if [ $? -ne 0 ]
       then 
           echo "$package is not installed so...going to install"
           dnf install $package -y
           VALIDATE $1 $package 
    else
           echo "$package is already installed"
done