#!/bin/bash

#Write a script that will work with parameters.

while [ $# -gt 0 ]; do

case $1 in
	-h | --help)
		echo "USAGE: $0 [-h] [--help] [-f filename] [--f filename])"
		exit 0
		;;
	-f | --file)
		FILE=$2
		if ! [ -f "$FILE" ]; then
		echo "File does not exists"
		exit 2
	fi

	LINES=$(cat "$FILE" | wc -l)
	WORDS=$(cat "$FILE" | wc -w)
	CHARACTERS=$(cat "$FILE" | wc -m)

	echo "===FILE:  $FILE==="
	echo "===LINES:  $LINES==="
	echo "===CHARACTERS: $CHARACTERS==="
	shift #throw away parameter's argument
	shift #throw away parameter's value
	;;
*)
	echo "USAGE: $0 [-h] [--help] [-f filename] [--f filename])"
                exit 1
		;;
esac
done
