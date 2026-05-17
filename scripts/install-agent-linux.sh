#!/bin/bash
# installation agent Ubuntu
apt update

# Install prerequisites
apt install -y wget

# Add Zabbix repository
wget https://repo.zabbix.com/zabbix/7.0/ubuntu/pool/main/z/zabbix-release/zabbix-release_latest+ubuntu24.04_all.deb

dpkg -i zabbix-release_latest+ubuntu24.04_all.deb

apt update

# Install agent
apt install -y zabbix-agent

# Configure agent
# Zabbix server (TechNova monitoring network)
sed -i 's/Server=127.0.0.1/Server=192.168.0.5/' /etc/zabbix/zabbix_agentd.conf
sed -i 's/ServerActive=127.0.0.1/ServerActive=192.168.0.5/' /etc/zabbix/zabbix_agentd.conf

# Enable and start service
systemctl enable zabbix-agent
systemctl restart zabbix-agent