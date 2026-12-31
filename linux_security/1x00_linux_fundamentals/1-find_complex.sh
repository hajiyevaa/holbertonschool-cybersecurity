#!/bin/bash
find /var/log/ -type f -size +1M -mtime -7 -not -name "*.gz" 2> /dev/null
