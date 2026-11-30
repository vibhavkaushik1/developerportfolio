# System Profile & Linux Command Outputs
**Student:** Vibhav Kaushik  
**Roll No:** 2601660020  
**Course Outcome:** CO1

## 1. System Information

```bash
# Command
uname -a
```

**Sample Output:**
```
Linux hostname 5.15.0-91-generic #101-Ubuntu SMP Tue Nov 14 13:30:00 UTC 2023 x86_64 x86_64 x86_64 GNU/Linux
```

```bash
# Command
cat /etc/os-release
```

**Sample Output:**
```
NAME="Ubuntu"
VERSION="22.04.3 LTS (Jammy Jellyfish)"
ID=ubuntu
ID_LIKE=debian
PRETTY_NAME="Ubuntu 22.04.3 LTS"
VERSION_ID="22.04"
```

## 2. Hardware & Resource Information

```bash
# CPU Info
lscpu | head -20
```

```bash
# Memory
free -h
```

```bash
# Disk Usage
df -h
```

```bash
# Block devices
lsblk
```

## 3. User & Process Information

```bash
whoami
id
ps aux | head -15
top -bn1 | head -20
```

## 4. Network Information

```bash
ip a
ip route
cat /etc/resolv.conf
```

## 5. File System Exploration

```bash
ls -la /
pwd
find /home -type f -name "*.txt" 2>/dev/null | head
du -sh ~/*
```

## How to Capture Your Own Outputs
1. Open terminal
2. Run each command above
3. Copy the real output
4. Replace the sample outputs in this file
5. Take screenshots and save them in the `Screenshots/` folder
