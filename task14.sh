#!/bin/bash
#

read -p "IS_PRIME_____" num
echo

IS_PRIME(){
	for (( i=2; i<num; i++)); do
			if ((num % i == 0 )); then
				echo NOT PRIME
				return 1
			else
				continue
			fi
		done

		echo Prime
		return 0

}
IS_PRIME $num
