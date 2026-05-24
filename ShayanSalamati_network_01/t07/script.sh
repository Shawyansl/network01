#!/bin/bash

#nc -zv is faster than telnet and better for scripts
# -z scans the port , -v shows the result

echo "Check HTTP port 80" > result.txt
nc -zv localhost 80 >> result.txt 2>&1

echo "Check SSH port 22" >> result.txt
nc -zv localhost 22 >> result.txt 2>&1

echo "Check MySQL port 3306" >> result.txt
timeout 3 telnet localhost 3306 >> result.txt 2>&1

# timeout 3 means :  if the connection takes more than 3 seconds, stop the operation

# I used (python3 -m http.server 80) to open port 80 and see a different result,
# so It works
