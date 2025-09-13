
#!/bin/bash

echo "==============================="
echo "   Network Checker Tool"
echo "==============================="

# Check internet connectivity
echo -e "\n[1] Checking Internet Connectivity..."
ping -c 2 8.8.8.8 > /dev/null 2>&1
if [ $? -eq 0 ]; then
	echo "Internet: Connected"
else
	echo "Internet: Not Connected"
fi

# Show IP address info
echo -e "\n[2] IP Address Information:"
ip addr show | grep 'inet '

# Show default gateway
echo -e "\n[3] Default Gateway:"
ip route | grep default

# Show DNS servers
echo -e "\n[4] DNS Servers:"
grep 'nameserver' /etc/resolv.conf

# Show active network interfaces
echo -e "\n[5] Active Network Interfaces:"
ip link show up | grep -E '^[0-9]:'

# Show open network connections
echo -e "\n[6] Open Network Connections (top 5):"
ss -tunap | head -n 6

echo -e "\nNetwork check complete."
