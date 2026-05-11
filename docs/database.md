# Initialisation base de données Zabbix

## Base créée

Nom : zabbix

## Utilisateur

User : zabbix

## Encodage

utf8mb4

## Commandes utilisées

CREATE DATABASE zabbix;
CREATE USER 'zabbix'@'localhost';
GRANT ALL PRIVILEGES ON zabbix.* TO 'zabbix'@'localhost';

# Import du schéma Zabbix

Commande utilisée :

zcat /usr/share/zabbix-sql-scripts/mysql/server.sql.gz | mysql -uzabbix -p zabbix

Résultat :

Import réussi.
Les tables Zabbix ont été créées dans MariaDB.

# Validation de la base Zabbix

Commande :

SHOW TABLES;

Résultat :

203 tables détectées.

Conclusion :

L'import du schéma Zabbix dans MariaDB est validé.


## Incident rencontré

Erreur de connexion lors de l'installation :

Access denied for user 'zabbix'@'localhost'

## Cause

Mot de passe incorrect saisi dans le wizard.

## Correctif

Réutilisation du mot de passe configuré dans MariaDB.

## Résultat

Connexion base de données validée.

## Date installation

2026