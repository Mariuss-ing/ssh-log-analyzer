#!/bin/bash
if [ ! -f "$1"  ]; then
	echo "Usage: ./analyze.sh file.log" >&2
	exit 1
fi
echo "Failed logins:"
grep -c "Failed" "$1"
echo "Top 5 IPs:"
grep "Failed" "$1" | awk '{print $(NF-3)}' | sort | uniq -c | sort -rn | head -n 5
echo "Targeted users:"
grep "Failed" "$1" | awk '{print $(NF-5)}' | sort | uniq -c | sort -rn
suspecti=$(grep "Failed" "$1" | awk '{print $(NF-3)}' | sort | uniq -c |awk '$1 >=3 {print $2}')
echo "Alerts:"
for ip in $suspecti; do
	if grep "Accepted" "$1" | grep -qF "from $ip "; then
		echo "ALERT: $ip logged in and has multiple failed attempts"
		fi
	done
