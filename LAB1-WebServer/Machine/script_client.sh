#!/bin/bash
#set -e

# Try systemd-style cgroup path (docker-<id>.scope)
container_id=$(grep -oP '(?<=docker-)[0-9a-f]+(?=\.scope)' /proc/self/cgroup | head -n1)

# If systemd pattern fails, try non-systemd (/docker/<id>)
if [ -z "$container_id" ]; then
  container_id=$(grep -oP '(?<=/docker/)[0-9a-f]+' /proc/self/cgroup | head -n1)
fi

if [ -z "$container_id" ]; then
  container_id=$(cat /etc/hostname)  
fi

# Define output file
OUTPUT_FILE="/results/${container_id}_ab.txt"
OUTPUT_FILE_R="/results/${container_id}_routerList.txt"
OUTPUT_FILE_P="/results/${container_id}_ping.txt"
OUTPUT_FILE_C="/results/${container_id}_curl.txt"


mkdir -p /results

# Run ApacheBench and write output to file
/usr/bin/ab  -n 2000 -c 10 http://10.0.2.110:80/ > $OUTPUT_FILE 2>&1

ip route list > $OUTPUT_FILE_R

ping -c 1 10.0.2.110 > $OUTPUT_FILE_P

curl http://10.0.2.100 > "$OUTPUT_FILE_C"


while true; do
    sleep 5m            
done