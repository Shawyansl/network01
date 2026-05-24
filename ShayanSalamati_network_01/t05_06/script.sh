#!bin/bash




sudo timeout 30 tcpdump -i wlo1 port 80 -w http_capture.pcap -c 100


sudo tcpdump -i wlo1 port 53 -w dns_capture.pcap -c 50
