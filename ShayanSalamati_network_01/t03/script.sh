#!/bin/bash

REP_FILE="report_connectivity"

echo "PING 8.8.8.8" > "$REP_FILE"
ping -c 5 8.8.8.8 >> "$REP_FILE"

echo -e "\nPING googlr.com" >> "$REP_FILE"
ping -c 5 google.com >> "$REP_FILE"

echo -e "\nDns resolution github.com" >> "$REP_FILE"
nslookup github.com >> "$REP_FILE"
