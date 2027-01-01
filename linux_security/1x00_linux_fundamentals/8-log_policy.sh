#!/bin/bash
chmod 2770 $1
chown root:$2 $1
echo "create 0640 root $2" | sudo tee -a /etc/logrotate.d/app
