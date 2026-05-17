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

# Actions de notification

## Action native Zabbix

Action utilisée :

Report problems to Zabbix administrators

## Configuration

Menu :

Alerts → Actions → Trigger actions

Etat :

Activé

## Opération

Envoyer le message aux groupes d'utilisateurs :
Zabbix administrators

Méthode :

Tous les médias

## Résultat

Le moteur d'alerting Zabbix est activé et prêt pour les tests de notification.

# Trigger personnalisé

## Objectif

Créer une alerte métier personnalisée.

## Hôte

srv-smb

## Trigger

Custom: High CPU usage on srv-smb

## Expression

min(/srv-smb/system.cpu.util,2m)>70

## Test

Charge CPU simulée avec stress.

## Résultat

Le trigger personnalisé est remonté dans Monitoring → Problems.

# Configuration notifications email

## Objectif

Mettre en place un canal de notification externe pour recevoir les alertes Zabbix.

## Type de média configuré

Gmail SMTP

## Paramètres utilisés

Serveur SMTP : smtp.gmail.com  
Port : 587  
Sécurité : STARTTLS  
Compte : technova.monitoring.lab@gmail.com  

## Test réalisé

Envoi d'un message test depuis Zabbix.

## Résultat

Échec de l'authentification.

Message retourné :

Login denied

## Diagnostic

- Connectivité Internet opérationnelle
- Le serveur Gmail répond correctement
- La validation en deux étapes Google a été activée
- La génération du mot de passe d'application a échoué

## Décision technique

Canal email mis en attente.

Bascule temporaire vers Telegram pour valider la chaîne de notification.