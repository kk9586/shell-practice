#!/bin/bash

echo "Please Enter username ::"
read -s username
echo "Entered user name is $username "

echo "Please enter your password"
read -s password
echo "Entered password is $password"

echo "All variables passed to the script are : $@"

person1=$1
person2=$2

echo "$person1::  Hi hello , how are you $person2"
echo "$person2::  I am fine, how about you $person1"
echo "$person1::  what are you doing $person2"
echo "$person2::  iam doing great $person1"

