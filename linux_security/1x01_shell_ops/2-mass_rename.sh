#!/bin/bash
find $1 -type f -maxdepth 1 -name "*.log" | xargs -I '{}' mv '{}' '{}.old' 
