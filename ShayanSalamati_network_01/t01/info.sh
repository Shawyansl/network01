#!/bin/bash
OUTPUT="info_network.txt"

{ echo "===Info Network===" 
	echo 
} > "$OUTPUT"

{ echo "Interface Networks: (ip link)"
	ip link 
	echo
} >> "$OUTPUT"

{ echo "currently IP Adress: (ip addr or ip a)"
	ip addr
	echo
} >> "$OUTPUT"

{ echo "Default Getway: (ip route | grep default)"
	ip route | grep default
	echo
} >> "$OUTPUT"

{ echo "DNS servers: (grep -v \"^#\" /etc/resolv.conf)"
	grep -v "^#" /etc/resolv.conf
} >> "$OUTPUT"
