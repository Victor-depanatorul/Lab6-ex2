#!/bin/bash
host=$1
ip=$2
dns=$3
lookup=`dig +short @"$dns" "$host" | head -n 1`
if [ "$lookup" = "$ip" ]; then
    echo "Bogus ip for $host!"
fi