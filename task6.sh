#!/bin/bash

read -p "Enter the email address:  " add

regex="^[a-z0-9._-]+@[a-z]{1,9}\.[a-z]{2,3}$"

if [[ $add =~ $regex ]]; then
	echo "email is correct"
else
	echo "invalid address"
fi
