# Installation rapide Zabbix

## Installation packages

apt update

apt install mariadb-server nginx php8.3-fpm zabbix-server-mysql zabbix-frontend-php zabbix-agent -y

## Base de données

CREATE DATABASE zabbix;
CREATE USER 'zabbix'@'localhost';
GRANT ALL PRIVILEGES...

## Import

zcat server.sql.gz | mysql ...

## Services

systemctl restart mariadb
systemctl restart zabbix-server
systemctl restart php8.3-fpm
systemctl restart nginx

## Correctif appliqué

Apache désactivé.
Nginx configuré avec PHP-FPM pour le frontend Zabbix.

## Test

http://IP:8080