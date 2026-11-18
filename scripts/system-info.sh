#!/bin/bash

echo "=== Rendszerinformaciok ==="
echo "Datum:"
date

echo "CPU terheles:"
uptime

echo "Memoria:"
free -h

echo "Lemezhasznalat:"
df -h /
