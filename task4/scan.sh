#!/usr/bin/env bash
# Task 4: run on Kali with sudo, against the isolated lab only.
set -euo pipefail
T="192.168.56.10 192.168.56.20 192.168.56.30 192.168.56.40"
mkdir -p task4
nmap -sn $T -oN task4/hosts.txt
nmap -sT -p- -T3 --reason -oA task4/connect $T
nmap -sS -p- -T3 --reason -oA task4/syn $T
nmap -sU --top-ports 100 -T3 --reason -oA task4/udp $T
for t in 2 3 4; do
  for run in 1 2 3; do
    nmap -sS --top-ports 1000 -T$t --reason -oA task4/T$t-run$run $T
  done
done
grep -h "Nmap done" task4/*.nmap
