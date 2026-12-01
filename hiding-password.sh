#!/bin/bash

echo "Please Enter username ::"
read -s username
echo "Entered user name is $username "

echo "Please enter your password"
read -s password
echo "Entered password is $password"

echo "All variables passed to the script are : $@"
