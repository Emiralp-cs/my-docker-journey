#!/bin/sh
echo "Merhaba! Bu yazı bir container'ın içinden geliyor."
echo "Container'ın adı (hostname): $(hostname)"
echo "İşletim sistemi: $(. /etc/os-release && echo "$PRETTY_NAME")"
