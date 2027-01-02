#!/bin/bash
until (nc -z "$1" 80) 
do
	sleep
	echo "Waiting..."
done
echo "Service UP!"
