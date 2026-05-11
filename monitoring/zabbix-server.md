# Configuration Zabbix Server

## Fichier modifié

/etc/zabbix/zabbix_server.conf

## Paramètre configuré

DBPassword=********

## Services redémarrés

- zabbix-server
- zabbix-agent
- nginx
- php8.3-fpm

## Etat des services

- Nginx : active
- PHP-FPM : active
- Zabbix Server : active
- MariaDB : active

## Changement de stack web

Suite à un problème Apache/PHP (PHP servi en texte brut),
migration vers :

- Nginx
- PHP-FPM
- Port 8080

Commande de validation :
nginx -t

## Accès interface

http://192.168.0.5:8080