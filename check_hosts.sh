#!/bin/bash
cat /etc/hosts | while read ip nume rest; do
    if ! nslookup "$nume" | grep -q "$ip"; then
        echo "Bogus IP for $nume in /etc/hosts!"
    fi
done
