TAP_DEV="tap0"
TAP_IP="172.16.0.1"
GUEST_IP="172.16.0.2"
MASK_SHORT="/30"

# Setup network interface
sudo ip link del "$TAP_DEV" 2> /dev/null || true
sudo ip tuntap add dev "$TAP_DEV" mode tap user "$(id -u)" group "$(id -g)"
sudo ip addr add "${TAP_IP}${MASK_SHORT}" dev "$TAP_DEV"
sudo ip link set dev "$TAP_DEV" up

# Enable ip forwarding
echo 1 | sudo tee /proc/sys/net/ipv4/ip_forward

# This tries to determine the name of the host network interface to forward
# VM's outbound network traffic through. If outbound traffic doesn't work,
# double check this returns the correct interface!
HOST_IFACE=$(ip -j route list default |jq -r '.[0].dev')

# Set up microVM internet access: NAT the guest's traffic out of the host
# interface. The table is recreated from scratch so that this block can be
# re-run safely.
sudo nft delete table firecracker 2> /dev/null || true
sudo nft add table firecracker
sudo nft "add chain firecracker postrouting { type nat hook postrouting priority srcnat; policy accept; }"
sudo nft add rule firecracker postrouting ip saddr "$GUEST_IP" oifname "$HOST_IFACE" counter masquerade

# Forwarded traffic is filtered in the standard FORWARD chain, which other
# software on the host (Docker, for example) shares. Create it with policy drop
# if it does not exist yet, so that the host only forwards what a rule allows.
if ! sudo nft list chain ip filter FORWARD > /dev/null 2>&1; then
    sudo nft add table ip filter
    sudo nft "add chain ip filter FORWARD { type filter hook forward priority filter; policy drop; }"
fi
# Allow traffic between the guest and the host interface. These rules only
# match on interfaces so that iptables, which manages this chain for Docker and
# others, can still read it.
sudo nft add rule ip filter FORWARD iifname "$TAP_DEV" oifname "$HOST_IFACE" accept comment \"firecracker\"
sudo nft add rule ip filter FORWARD iifname "$HOST_IFACE" oifname "$TAP_DEV" accept comment \"firecracker\"

# On top of that, only let replies to connections the guest opened reach it.
# This chain has policy accept because it must not decide for any other
# traffic: a packet has to pass both this chain and FORWARD.
sudo nft "add chain firecracker forward { type filter hook forward priority filter; policy accept; }"
sudo nft add rule firecracker forward oifname "$TAP_DEV" ct state established,related accept
sudo nft add rule firecracker forward oifname "$TAP_DEV" drop

./firecracker --config-file vm_config.json --no-api

sudo ip link del "$TAP_DEV" 2> /dev/null || true
sudo nft delete table firecracker
