#!/bin/bash

NAME="Irancell TF-i60 B1-2.4 GHz"

sudo nmcli connection modify "$NAME" \
    ipv4.addresses 192.168.1.100/24 \
    ipv4.gateway 192.168.1.1 \
    ipv4.dns "8.8.8.8,1.1.1.1" \
    ipv4.method manual

sudo nmcli connection down "$NAME"
sudo nmcli connection up "$NAME"

