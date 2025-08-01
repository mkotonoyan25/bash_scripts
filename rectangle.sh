#!/bin/bash

read -p "Enter the size1: " a
read -p "Enter the size2: " b

for (( i=1; i<=$a; i++ )); do
	for (( j=1; j<=$b; j++)); do
		if [[ $i -eq 1 || $i -eq $a || $j -eq 1 ||  $j -eq $b ]]; then
		echo -n "# "
	else
		echo -n "  "
		fi
	done
	echo
done
