```bash
#!/bin/bash

echo "======================================"
echo " DAY 2: PROCESS MANAGEMENT & MONITORING"
echo "======================================"

# 1. PROCESS MANAGEMENT
echo -e "\n1. Running Processes"
ps aux

echo -e "\n2. Display First 10 Processes"
ps aux | head -10

echo -e "\n3. Find Bash Process"
pgrep bash

echo -e "\n4. Display Active Processes"
top -b -n 1 | head -15

# 2. BACKGROUND JOBS
echo -e "\n5. Running a Process in Background"
sleep 300 &
SLEEP_PID=$!

echo "Background process PID: $SLEEP_PID"

echo -e "\n6. Display Background Jobs"
jobs

echo -e "\n7. Terminating Background Process"
kill "$SLEEP_PID"
wait "$SLEEP_PID" 2>/dev/null

echo "Background process terminated"

# 3. MEMORY MONITORING
echo -e "\n8. Memory Usage"
free -h

# 4. DISK MONITORING
echo -e "\n9. Disk Space Usage"
df -h

echo -e "\n10. Current Directory Size"
du -sh *

# 5. SYSTEM INFORMATION
echo -e "\n11. Kernel and System Information"
uname -a

echo -e "\n12. System Uptime"
uptime

echo -e "\n13. Hostname"
hostname

echo -e "\n14. Current User"
whoami

echo -e "\n======================================"
echo " DAY 2 COMPLETED"
echo "======================================"

# MANUAL PRACTICE (Run separately in terminal)
# sleep 300 &
# jobs
# fg
# kill PID
```