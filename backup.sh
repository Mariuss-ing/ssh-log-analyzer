#!/bin/bash
if [ ! -d "$1" ]; then
	echo "Folosire: ./backup.sh folder" >&2
	exit 1
fi
destinatie="$HOME/backups"
nume=$(basename "$1")
data=$(date +%F)
arhiva="$destinatie/${nume}_$data.tar.gz"
mkdir -p "$destinatie"
tar -czf "$arhiva" "$1" || exit 1
echo "Backup creat: $arhiva"
find "$destinatie" -name "${nume}_*.tar.gz" -mtime +7 -delete

