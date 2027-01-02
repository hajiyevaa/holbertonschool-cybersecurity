#!/bin/bash
for i in $(cat $1)
do
	if (id $i &> /dev/null); then
		usermod -L $i
		echo "User $i locked"
	else
		echo "User $i not found"
	fi
done
