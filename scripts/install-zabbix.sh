#!/bin/bash

# Update system
apt update

# Install prerequisites
apt install -y wget curl gnupg

# Add Zabbix repository
wget https://repo.zabbix.com/zabbix/7.0/ubuntu/pool/main/z/zabbix-release/zabbix-release_latest+ubuntu24.04_all.deb

dpkg -i zabbix-release_latest+ubuntu24.04_all.deb

apt update

# Install core packages
apt install -y mariadb-server nginx php8.3-fpm

# Install Zabbix packages
apt install -y \
zabbix-server-mysql \
zabbix-frontend-php \
zabbix-sql-scripts \
zabbix-agent

# Enable services
systemctl enable mariadb
systemctl enable nginx  
systemctl enable php8.3-fpm
systemctl enable zabbix-server
systemctl enable zabbix-agent

# Start services
systemctl restart mariadb
systemctl restart nginx
systemctl restart php8.3-fpm
systemctl restart zabbix-server
systemctl restart zabbix-agent