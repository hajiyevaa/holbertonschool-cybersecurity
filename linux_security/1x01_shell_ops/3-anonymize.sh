#!/bin/bash
# sed -E 's/\b{1..255}\.{1..255}\.{1..255}\.{1..255}\b/[REDACTED_IP]/g' $1
OCTET='([0-9]|[1-9][0-9]|1[0-9][0-9]|2[0-4][0-9]|25[0-5])'
sed -E "s/\b$OCTET(\.$OCTET){3}\b/[REDACTED_IP]/g" $1
