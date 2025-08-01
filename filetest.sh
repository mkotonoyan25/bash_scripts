#!/bin/bash

#for provided file print summery of what permissins user has granted
#example:    . /filetest.sh hello.txt
#read: YES
#write: yes
#Execute: no

#argument check
if [ $# -ne 1 ]; then 
	echo "Provide exact one argument"
	exit 1
fi

#variable assignment
FILE=$1

#check if the file exists 
if [ -f $FILE ]; then

	#default variables
	VAR_READ="NO"
	VAR_WRITE="NO"
	VAR_EXE="NO"

	#check if file is readable
	if [ -r $FILE ]; then
		VAR_READ="YES"
	fi

	#check if file is writable
	if [ -w $FILE ]; then
		VAR_WRITE="YES"
	fi

	#check if file is executable
	if [ -x $FILE ]; then
		VAR_EXE="YES"
	fi
	
	#write permissions summery to user
	echo ===FILE: $FILE===
	echo "READ:    $VAR_READ"
	echo "WRITE:   $VAR_WRITE"
	echo "EXECUTE: $VAR_EXE"
else
	if [ -d $FILE ]; then
		echo $FILE is a directory
	else
	echo FILE: $FILE does not exists
	fi
	fi
