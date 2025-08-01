#!/bin/bash

read -p "Enter the size:  " size

for ((i=1; i<=size; i++)); do	
	for ((j=i; j<size;j++)); do
		echo -n " "
	done
	for ((a=1; a<=( 2 * i - 1 ); a++)); do
		echo -n "*"
	done
	echo
done
for ((i=(size - 1); i>=1; i--)); do
	for ((j=size; j>i; j--)); do
		echo -n " "
	done
	for ((a=1; a<=( 2 * i - 1 ); a++)); do
		echo -n "*"
	done
	echo
done


