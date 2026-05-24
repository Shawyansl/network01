#!/bin/bash

iperf3 -c 127.0.0.1 -u -b 100M > report_performance.txt
echo "run successfuly!"

