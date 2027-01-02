#!/bin/bash
while read -r i
do
	if (id $i &> /dev/null); then
		usermod -L $i
		echo "User $i locked"
	else
		echo "User $i not found"
	fi
done < $1
