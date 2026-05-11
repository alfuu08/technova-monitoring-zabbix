# Installation Zabbix Server

## Environnement

Serveur : srv-zabbix  
OS : Ubuntu Server 24.04  
IP : 192.168.0.5

## Packages installés

- zabbix-server-mysql
- zabbix-frontend-php
- nginx
- zabbix-sql-scripts
- zabbix-agent
- mariadb-server
- php8.3-fpm

## Services

- MariaDB
- Nginx
- PHP-FPM
- Zabbix Server

## Etat initial des services

MariaDB : active  
Nginx : active  
Zabbix Server : active
PHP-FPM : active


## Incident rencontré

Lors de l'installation du frontend Zabbix, Apache affichait le code PHP brut.

## Diagnostic

PHP était installé mais non interprété correctement par Apache.

## Correctif

Migration de la stack web :

- Apache → Nginx
- PHP module → PHP-FPM

## Résultat

Frontend accessible sur :

http://192.168.0.5:8080

Dashboard Zabbix opérationnel.