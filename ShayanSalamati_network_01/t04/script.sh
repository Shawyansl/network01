#!bin/bash

REPORT_FILE="ports_status.txt"

echo "Listening TCP Ports:" > "$REPORT_FILE"
ss -tln >> "$REPORT_FILE"
# ss -tln better than netstat -tln
# -t TCP , -l listen , -n numerical

echo -e "\nEstablished Connections:" >> "$REPORT_FILE"
ss -tan | grep ESTAB >> "$REPORT_FILE"
# -t TCP , -a all , -n numerical

echo -e "\nProccesses on ports 80, 443:" >> "$REPORT_FILE"
sudo ss -tulnp | grep -E ":80|:443" >> "$REPORT_FILE"

