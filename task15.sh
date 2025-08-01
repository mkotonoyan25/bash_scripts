#!/bin/bash
#Write a Bash script that uses a while loop to read lines from a file and uses an if statement to print lines that contain a specific word provided by the user.

read -p "enter the word   " word
while read -r line; do
	if [[ $line == *$word* ]]; then
	echo $line
	fi
done < "task14.sh"
	
