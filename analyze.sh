#!/bin/bash
echo "Autentificari esuate:"
grep -c "Failed" "$1"
echo "Top 5 IP-uri"
grep "Failed" "$1" | awk '{print $(NF-3)}' | sort | uniq -c | sort -rn | head -n 5
echo "Useri incercati:"
grep "Failed" "$1" | awk '{print $(NF-5)}' | sort | uniq -c | sort -rn

