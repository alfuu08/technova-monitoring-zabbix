#!/bin/bash

systemctl status mariadb
systemctl status nginx
systemctl status php8.3-fpm
systemctl status zabbix-server
systemctl status zabbix-agent
ss -tulpn | grep 10050