#!/bin/bash
ls -l $(find $1 -type f -size +1k -maxdepth 1) | sed 's/\// /g' | awk '{print $NF}' 
