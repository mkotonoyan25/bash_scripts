#!/bin/bash
#Write a program that will add, subtract, multiply, or divide two numbers

Calculator() {
	CHAR=$1
	NUM1=$2
	NUM2=$3
case $CHAR in
	"+")
		echo "$((NUM1 + NUM2)) "
		;;
	"-")
		echo "$((NUM1 - NUM2))"
	;;
"*")
		echo "$((NUM1 * NUM2))"
	;;
"/")
		if [[ $NUM2 -eq 0 ]]; then
			echo "=== separator can not be 0 === "
	return 1
else
	echo "$((NUM1 / NUM2))"
	fi
	;;
	"0")
		echo "Exiting the program"
		return 1
		;;
	*)
	echo "Invalid character (not ‘0’, ‘+’, ‘-’, ‘*’, ‘/’)"
	return 1
	;;
esac
}

read -p "Choose the option (‘+’, ‘-’, ‘*’, ‘/’) or 0 to exit: " CHAR

if [[ $CHAR == "0" ]]; then
        echo "Exiting the program"
        exit 1
fi
while [[ $CHAR != 0 ]]; do
	read -p "Enter the first number - " NUM1
	read -p "Enter the second number - " NUM2
	
Calculator "$CHAR" "$NUM1" "$NUM2"
read -p "Choose the option (‘+’, ‘-’, ‘*’, ‘/’) or 0 to exit: " CHAR

done

echo "exiting the program"


