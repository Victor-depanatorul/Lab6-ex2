#!/bin/bash
prima_adresa="0"
cat /etc/hosts | while read adresa nume _; do
    if [[ ! -z "$adresa" && "$adresa" != "#" ]]; then
        prima_adresa="1"
        adresa_lookup=`nslookup "$nume" 2>/dev/null | grep "Address:" | sed -n "2p" | awk '{print $2}'`
    if [ -z "$adresa_lookup" ]; then
        continue
    fi
    if [ "$adresa" != "$adresa_lookup" ]; then
        echo "Bogus IP for $nume in /etc/hosts!"
    fi
    elif [ "$prima_adresa" = "1" ]; then
        break
    fi
done