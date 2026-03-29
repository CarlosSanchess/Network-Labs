#!/bin/bash
/sbin/ip route replace default via 10.0.2.254
nginx -g "daemon off;"

container_id=$(grep -oP '(?<=docker-)[0-9a-f]+(?=\.scope)' /proc/self/cgroup | head -n1)

# If systemd pattern fails, try non-systemd (/docker/<id>)
if [ -z "$container_id" ]; then
  container_id=$(grep -oP '(?<=/docker/)[0-9a-f]+' /proc/self/cgroup | head -n1)
fi

if [ -z "$container_id" ]; then
  container_id=$(cat /etc/hostname)  
fi


mkdir -p /results

OUTPUT_FILE="/results/load.txt"

sleep 30

# Write header
echo "Load Average: 1min, 5min, 15min" > "$OUTPUT_FILE"

# Append load averages
echo -n "Load: " >> "$OUTPUT_FILE"
uptime | awk -F'load average:' '{print $2}' | awk '{print $1, $2, $3}' >> "$OUTPUT_FILE"