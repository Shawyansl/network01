#!/bin/bash

# network_monitor.sh
# Shows interface statistics every 5 seconds, calculates bandwidth (down/up),
# counts active connections, prints Top 5 IPs (by number of connections),
# and appends everything to monitoring_log.txt

IF=eth0
LOG=monitoring_log.txt

# Read initial RX/TX bytes from /proc/net/dev (baseline for bandwidth calculation)
RX0=$(awk -v i="$IF" '$1 ~ i":" {print $2}' /proc/net/dev)
TX0=$(awk -v i="$IF" '$1 ~ i":" {print $10}' /proc/net/dev)

while true; do
  sleep 5

  # 1) Network interface statistics (raw line from /proc/net/dev)
  LINE=$(grep "$IF:" /proc/net/dev)

  # 2) Bandwidth usage over the last 5 seconds
  # Read current RX/TX bytes
  RX1=$(awk -v i="$IF" '$1 ~ i":" {print $2}' /proc/net/dev)
  TX1=$(awk -v i="$IF" '$1 ~ i":" {print $10}' /proc/net/dev)

  # Convert bytes delta -> Kbps: (bytes * 8 bits) / 5 seconds / 1000
  DOWN=$(( (RX1 - RX0) * 8 / 5 / 1000 ))   # Download Kbps
  UP=$(( (TX1 - TX0) * 8 / 5 / 1000 ))     # Upload Kbps

  # Update baseline for next loop
  RX0=$RX1
  TX0=$TX1

  # 3) Active connections count (TCP/UDP)
  # Note: ss output includes a header line, so this is an approximate count
  ACTIVE=$(ss -ntu | wc -l)

  # 4) Top 5 IP addresses (most connections = most "traffic" approximation)
  # Take peer address column, remove port, count, sort, show top 5
  TOP5=$(ss -ntu | awk 'NR>1{print $5}' | cut -d: -f1 | sort | uniq -c | sort -nr | head -5)

  # Build output block
  OUT="[$(date '+%F %T')]
$LINE
Bandwidth: DOWN=${DOWN}Kbps UP=${UP}Kbps
Active connections: $ACTIVE
Top 5 IPs:
$TOP5
---------------------"

  # 5) Append results to log file (and also show on screen)
  echo "$OUT" | tee -a "$LOG" >/dev/null
done
