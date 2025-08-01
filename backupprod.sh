#!/bin/bash

#backup all .pdf files from prod location: /home/tonoyan/prod to backup destination.
#script takes one argument:
#destination path - which needs to end with /backup e.g.   /home/tonoyan/backup

PROD=/home/tonoyan/prod

#argument check
if [ $# -ne 1 ]; then
	echo "only one argument is needed, run $0 destination-path"
	exit 1
fi

#destination path check
DESTINATION=$1
if [[ $DESTINATION != */backup ]]; then
	echo wrong detination path, destination path must ends with /backup
	exit 2
fi

#Create destination folder
DATE=$( date +"%Y-%m-%d_%H_%M_%S" )
mkdir -p  $DESTINATION/$DATE

#copy from prod to detination
cp $PROD/*.pdf $DESTINATION/$DATE

#test exit status of copy command
if [ $? -eq 0 ]; then
	echo backup ok
else echo backup failed
fi

