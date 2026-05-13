# Alerting

## Objectif

Recevoir des alertes en cas de panne.

## Types d'alertes prévues

- Serveur inaccessible
- CPU élevé
- RAM élevée
- Espace disque faible

## Canaux envisagés

- Email
- Telegram

# Vérification des déclencheurs natifs

## Objectif

Valider les alertes automatiquement déployées par les templates Zabbix.

## Hôtes vérifiés

- srv-smb
- srv-ftp
- PC01

## Alertes détectées

### Linux

- High CPU utilization
- High memory utilization
- Disk space low
- Zabbix agent unavailable
- Network interface issues

### Windows

- High CPU utilization
- High memory utilization
- Disk space low
- Zabbix agent unavailable

## Résultat

Tous les templates remontent correctement les triggers natifs.on