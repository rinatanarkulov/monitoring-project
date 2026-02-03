#!/bin/bash
echo "=== Server Health Check ==="
echo "Date: $(date)"
echo "CPU Usage:"
top -bn1 | grep "Cpu"
echo "Memory:"
free -h
echo "Disk:"
df -h
echo "Docker Containers:"
docker ps
echo "K8s Pods:"
microk8s kubctl get pods
