#!/bin/bash
# The PC's side of native_sim's network, on Linux: a virtual network card
# "zeth", and dnsmasq, which gives the station an address (DHCP) and knows the
# name pc.lan (DNS). Ctrl+C stops it and removes the card.
#
#   sudo bash pc/network.sh
set -euo pipefail

ip tuntap add dev zeth mode tap user "${SUDO_USER:-root}"
trap 'ip link delete zeth' EXIT
ip address add 192.0.2.1/24 dev zeth
ip link set zeth up

dnsmasq --no-daemon --no-resolv --no-hosts \
  --interface=zeth --bind-interfaces \
  --dhcp-range=192.0.2.50,192.0.2.99 --dhcp-leasefile=/tmp/zeth.leases \
  --address=/pc.lan/192.0.2.1 --log-queries
