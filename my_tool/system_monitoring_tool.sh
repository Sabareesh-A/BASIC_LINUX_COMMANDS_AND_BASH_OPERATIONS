#!/bin/bash

# Function to check disk usage
check_disk() {
    THRESHOLD=80
    USAGE=$(df / | grep / | awk '{ print $5 }' | sed 's/%//g')
    if [ "$USAGE" -gt "$THRESHOLD" ]; then
        echo "Warning: Disk usage is above $THRESHOLD%. Current usage is ${USAGE}%."
    else
        echo "Disk usage is normal: ${USAGE}%."
    fi
}

# Function to monitor CPU and memory
monitor_cpu_mem() {
    echo "CPU and Memory usage on $(date)"
    top -b -n1 | head -5
    free -h
}

# Function to show top memory-consuming processes
top_processes() {
    echo "Top 5 memory consuming processes:"
    ps aux --sort=-%mem | head -6
}

# Function to check for system updates
check_updates() {
    echo "Checking for updates on $(date)"
    sudo apt update
}

# Function to backup files
backup_files() {
    SRC="$HOME/documents"
    DEST="$HOME/backup"
    mkdir -p "$DEST"
    cp -r "$SRC"/* "$DEST"
    echo "Backup completed on $(date)"
}

# Main menu using case statement
echo "Select an option:"
echo "1) Check Disk Usage"
echo "2) Monitor CPU and Memory"
echo "3) Show Top Processes"
echo "4) Check System Updates"
echo "5) Backup Files"
read -p "Enter your choice [1-5]: " choice

case $choice in
    1) check_disk ;;
    2) monitor_cpu_mem ;;
    3) top_processes ;;
    4) check_updates ;;
    5) backup_files ;;
    *) echo "Invalid option." ;;
esac
