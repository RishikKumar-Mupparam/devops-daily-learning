# Day 02 – Linux Process Management & System Monitoring

## Overview

On Day 2 of my DevOps daily learning journey, I focused on Linux Process Management and System Monitoring.

Process management helps in monitoring, controlling, and managing running processes in a Linux system. System monitoring helps understand CPU usage, memory consumption, disk space, and overall system performance.

These concepts are important for DevOps engineers to monitor servers, troubleshoot issues, and maintain system stability.

## Topics Covered

### 1. Process Management

Process management involves monitoring and controlling processes running in a Linux operating system.

Commands practised:

| Command | Description |
|---|---|
| `ps aux` | Displays all running processes |
| `top` | Monitors processes in real time |
| `pgrep bash` | Finds the process ID of bash |
| `kill PID` | Terminates a process using its PID |

### 2. Background Process Management

Linux allows processes to run in the background without blocking the terminal.

Commands practised:

| Command | Description |
|---|---|
| `sleep 300 &` | Runs a process in the background |
| `jobs` | Lists background jobs in the current shell |
| `fg` | Brings a background job to the foreground |

### 3. Memory Monitoring

Memory monitoring helps identify RAM and swap usage.

```bash
free -h
```

**Description:** Displays total, used, available RAM and swap memory in a human-readable format.

### 4. Disk Monitoring

Disk monitoring helps check filesystem storage and directory sizes.

| Command | Description |
|---|---|
| `df -h` | Displays filesystem disk usage |
| `du -sh *` | Displays the size of files and directories |

### 5. System Information

These commands provide information about the Linux system.

| Command | Description |
|---|---|
| `uname -a` | Displays kernel and system information |
| `uptime` | Displays system running time and load average |
| `hostname` | Displays the system hostname |
| `whoami` | Displays the current username |



## Key Learnings

- Understood how Linux processes work.
- Learned how to monitor running processes.
- Practised managing background processes.
- Learned how to check RAM and disk usage.
- Understood basic Linux system information commands.
- Learned the importance of system monitoring in DevOps.

## Importance in DevOps

Process management and system monitoring are essential in DevOps because they help engineers:

- Monitor server performance.
- Identify resource-intensive processes.
- Troubleshoot application issues.
- Detect memory and disk usage problems.
- Maintain system availability and stability.

## Conclusion

Day 02 helped me understand Linux Process Management and System Monitoring through practical command-line exercises. These skills provide a foundation for managing Linux servers and troubleshooting issues in real-world DevOps environments.

**#100DaysOfDevOps #Linux #DevOps #SystemMonitoring #ProcessManagement #LearningInPublic**