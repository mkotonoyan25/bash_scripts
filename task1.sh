#!/bin/bash

read -p "Enter the number:  " num

qar=$((num * num))

if [[ $qar =~ $num$ ]]; then
	echo $num
else
	echo wrong number
fi
