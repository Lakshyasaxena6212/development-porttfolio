#!/bin/bash
# Generates Linux/system_profile.md and commands_output.txt from YOUR machine
OUT=Linux/system_profile.md
cat > $OUT <<MD
# System Profile

| Component | Specification |
|-----------|---------------|
| CPU Model | $(lscpu | awk -F: '/Model name/ {gsub(/^ +/,"",$2); print $2}') |
| CPU Cores | $(nproc) |
| Total RAM | $(free -h | awk '/Mem:/ {print $2}') |
| Available RAM | $(free -h | awk '/Mem:/ {print $7}') |
| Primary Storage | $(lsblk -d -o NAME,SIZE,ROTA | awk 'NR==2 {print $2 (($3==0)?" (SSD)":" (HDD)")}') |
| OS | $(. /etc/os-release; echo $PRETTY_NAME) |
| Kernel | $(uname -r) |

## Binary Number Representation

### Decimal 75 to binary
- 75 ÷ 2 = 37 remainder 1
- 37 ÷ 2 = 18 remainder 1
- 18 ÷ 2 = 9 remainder 0
- 9 ÷ 2 = 4 remainder 1
- 4 ÷ 2 = 2 remainder 0
- 2 ÷ 2 = 1 remainder 0
- 1 ÷ 2 = 0 remainder 1

Reading remainders bottom to top: **75 = 1001011₂**

### Binary 110101 to decimal
| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|-----|---|---|---|---|---|---|
| Weight | 32 | 16 | 8 | 4 | 2 | 1 |

32 + 16 + 0 + 4 + 0 + 1 = **53**

### Why binary?
Computers use binary because electronic circuits reliably have just two states (on/off), making hardware simple and dependable.
MD
: > Linux/commands_output.txt
for c in "ls -la ~" "ps aux | head -10" "df -h" "free -h"; do
  echo "\$ $c" >> Linux/commands_output.txt
  bash -c "$c" >> Linux/commands_output.txt 2>&1
  echo >> Linux/commands_output.txt
done
