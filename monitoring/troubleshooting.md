# Incident 1 rencontré : Frontend Zabbix inaccessible

## Symptôme
Le frontend affichait le code PHP brut.

## Diagnostic
Apache fonctionnait.
PHP était installé.
MariaDB fonctionnait.

## Cause
Apache ne traitait pas les fichiers PHP.

## Correctif
Migration vers Nginx + PHP-FPM.

## Résultat
Frontend Zabbix accessible sur :

http://192.168.0.5:8080

## Incident 2 : Connexion base impossible

### Message

Access denied for user 'zabbix'@'localhost'

### Cause

Mot de passe incorrect.

### Correctif

Réutilisation du mot de passe MariaDB correct.

### Résultat

Wizard terminé avec succès.

## Incident 3 : Paquet zabbix-agent introuvable sur Ubuntu

### Message

E: Impossible de trouver le paquet zabbix-agent

### Cause

Le dépôt officiel Zabbix n'était pas configuré sur Ubuntu.

### Correctif

Ajout du dépôt Zabbix 7.0 compatible Ubuntu 24.04.

### Résultat

Installation de l'agent réussie.
