#!/bin/bash

# Update system
apt update

# Install core packages
apt install -y mariadb-server nginx php8.3-fpm

# Install Zabbix packages
apt install -y \
zabbix-server-mysql \
zabbix-frontend-php \
zabbix-sql-scripts \
zabbix-agent

