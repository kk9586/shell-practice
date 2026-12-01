person1=$1
person2=$2

echo "$person1::  Hi hello , how are you $person2"
echo "$person2::  I am fine, how about you $person1"
echo "$person1::  what are you doing $person2"
echo "$person2::  iam doing great $person1"


echo "All variables passed to the script : $@"
echo "execution of previous command is success or not : $?"
echo "Number of variables passed to the script : $#"
echo "current working directory : $PWD"
echo "Home directory of current user : $HOME"
echo "PID of the script executing now : $$"


