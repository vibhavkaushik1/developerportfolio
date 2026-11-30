#!/bin/bash
# ============================================================
# System Information Collector
# Student : Vibhav Kaushik
# Roll No : 2601660020
# ============================================================

OUTPUT_FILE="system_report_$(date +%Y%m%d).txt"

{
    echo "=============================================="
    echo "       SYSTEM INFORMATION REPORT"
    echo "       Student: Vibhav Kaushik"
    echo "       Roll No: 2601660020"
    echo "       Generated: $(date)"
    echo "=============================================="
    echo ""
    echo "----- OS Information -----"
    uname -a
    cat /etc/os-release
    echo ""
    echo "----- CPU Information -----"
    lscpu | grep -E 'Model name|CPU\(s\)|Thread|Core|Socket|MHz'
    echo ""
    echo "----- Memory Information -----"
    free -h
    echo ""
    echo "----- Disk Usage -----"
    df -h
    echo ""
    echo "----- Logged-in Users -----"
    who
    echo ""
    echo "----- Top 5 Processes by Memory -----"
    ps aux --sort=-%mem | head -6
    echo ""
    echo "----- Network Interfaces -----"
    ip -br a
    echo ""
    echo "=============================================="
    echo "Report saved successfully."
} | tee "$OUTPUT_FILE"

echo "Report written to: $OUTPUT_FILE"
