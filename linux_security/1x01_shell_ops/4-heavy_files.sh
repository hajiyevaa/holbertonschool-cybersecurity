#!/bin/bash
ls -l $(find $1 -maxdepth 1 -type f -size +1024c ) | sed 's/\// /g' | awk '{print $NF}' 
