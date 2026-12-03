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
           echo "$2 is failed...please check"
        else
           echo "$2 is success"
    fi          
}

USAGE(){

    echo "USAGE:: sudo 09-loops.sh pack1 pack2"
}

if [ $# -eq 0 ]
    then 
        USAGE
    fi 


CHECK_ROOT

for package in $@
do
    
    dnf list installed $package
    if [ $? -ne 0 ] 
     then 
           echo "$package is not installed so...going to install"
           dnf install $package -y
           VALIDATE $? "installing $package" 
    else
           echo "$package is already installed"
    fi       
done