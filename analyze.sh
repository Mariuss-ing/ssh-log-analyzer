#!/bin/bash
echo "Autentificari esuate:"
grep -c "Failed" "$1"
echo "Top 5 IP-uri"
grep "Failed" "$1" | awk '{print $(NF-3)}' | sort | uniq -c | sort -rn | head -n 5
echo "Useri incercati:"
grep "Failed" "$1" | awk '{print $(NF-5)}' | sort | uniq -c | sort -rn
suspecti=$(grep "Failed" "$1" | awk '{print $(NF-3)}' | sort | uniq -c |awk '$1 >=3 {print $2}')
echo "Alerte:"
for ip in $suspecti; do
	if grep "Accepted" "$1" | grep -qF "from $ip "; then
		echo "ALERTA: $ip a intrat dupa mai multe esecuri"
		fi
	done
