#!/bin/bash

echo "===== FAILED LOGIN ANALYSIS ====="

echo "Total Failed Events:"
cat ../raw-logs/failed_logins.txt | wc -l

echo "SSH Related Failures:"
cat ../raw-logs/ssh_failed.txt | wc -l

echo "Possible Attacking IPs:"
grep -Eo '[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+' ../raw-logs/ssh_failed.txt | sort | uniq -c | sort -nr | head

