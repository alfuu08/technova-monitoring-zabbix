#!/bin/bash

# PHP modules
php -v
dpkg -l | grep php

# Nginx config validation
nginx -t

# Ports listening
ss -tulpn | grep 8080

# Logs
journalctl -xeu zabbix-server
journalctl -xeu nginx