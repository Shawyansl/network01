#!/bin/bash

TARGET="google.com"
OUTPUT="https_test_report.txt"

echo "Connection Status:" > $OUTPUT
curl -Iv https://$TARGET 2>&1 | grep -E "SSL|TLS|expire" >> $OUTPUT
echo "" >> $OUTPUT

echo "SSL Certificate Chain:" >> $OUTPUT
openssl s_client -connect $TARGET:443 -showcerts >> $OUTPUT
echo "" >> $OUTPUT

echo "TLS Version:" >> $OUTPUT
curl -Iv https://$TARGET 2>&1 | grep "SSL connection using" >> $OUTPUT
echo "" >> $OUTPUT

echo "Certificate Expiry Date:" >> $OUTPUT
echo | openssl s_client -connect $TARGET:443 2>/dev/null | openssl x509 -noout -dates >> $OUTPUT

echo "------------------------------------" >> $OUTPUT
echo "Test completed. Results saved in $OUTPUT"

