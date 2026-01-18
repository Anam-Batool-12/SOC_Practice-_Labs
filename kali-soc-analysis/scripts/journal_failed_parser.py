file = open("../raw-logs/failed_logins.txt")
data = file.readlines()

count = len(data)

print("Total failed authentication events:", count)

ips = []

import re

for line in data:
    ip = re.findall(r'[0-9]+(?:\.[0-9]+){3}', line)
    if ip:
        ips.append(ip[0])

print("Unique suspicious IPs:", set(ips))

