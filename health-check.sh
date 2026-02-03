#!/bin/bash
LOG_DIR=~/monitoring-project/logs
mkdir -p $LOG_DIR
LOG_FILE="$LOG_DIR/health-$(date +%Y%m%d_%H%M%S).log"

echo "=== Server Health Check ===" | tee $LOG_FILE
echo "Date: $(date)" | tee -a $LOG_FILE
echo "" | tee -a $LOG_FILE

echo "--- CPU ---" | tee -a $LOG_FILE
top -bn1 | grep "Cpu" | tee -a $LOG_FILE
echo "" | tee -a $LOG_FILE

echo "--- Memory ---" | tee -a $LOG_FILE
free -h | tee -a $LOG_FILE
echo "" | tee -a $LOG_FILE

echo "--- Disk (Main Only) ---" | tee -a $LOG_FILE
df -h /dev/nvme0n1p2 | tee -a $LOG_FILE
echo "" | tee -a $LOG_FILE

echo "--- Docker ---" | tee -a $LOG_FILE
docker ps | tee -a $LOG_FILE
echo "" | tee -a $LOG_FILE

echo "--- Kubernetes Pods ---" | tee -a $LOG_FILE
microk8s kubectl get pods | tee -a $LOG_FILE

echo "" | tee -a $LOG_FILE
echo "Log saved: $LOG_FILE" | tee -a $LOG_FILE
