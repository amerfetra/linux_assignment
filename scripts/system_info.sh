#!/bin/bash

NAME="AMER FETRA BIN ABDULLAH" 
LOG_FILE="$HOME/linux_assignment/logs/system_log_$(date +%Y%m%d).log"

print_and_log() {
    echo -e "$1" | tee -a "$LOG_FILE"
}

> "$LOG_FILE"

print_and_log "========================================="
print_and_log "Welcome, $NAME!"
print_and_log "========================================="
print_and_log "Current Date & Time: $(date)"
print_and_log ""
print_and_log "--- DISK USAGE ---"
print_and_log "$(df -h /)"
print_and_log ""
print_and_log "--- MEMORY USAGE ---"
print_and_log "$(free -h)"
print_and_log ""
print_and_log "--- TOP 5 PROCESSES BY CPU ---"
print_and_log "$(ps -eo pid,cmd,%cpu --sort=-%cpu | head -n 6)"
print_and_log "========================================="
print_and_log "Output successfully saved to: $LOG_FILE"
