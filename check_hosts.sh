#!/bin/bash
check_ip() {
    if ! nslookup "$1" "$3" | grep -q "$2"; then
        echo "Bogus IP for $1 in /etc/hosts!"
    fi
}

cat /etc/hosts | while read ip nume rest; do
    check_ip "$nume" "$ip" 8.8.8.8
done
echo "Edi"
