# Agents Zabbix

## Objectif

Installer les agents Zabbix sur les machines supervisées afin de remonter :

- CPU
- RAM
- Load
- Disk
- Network

## Machines cibles

- srv-smb (Debian 12)
- srv-ftp (Ubuntu Server)
- win-client (Windows 10)

## Port utilisé

10050/TCP

---

# Déploiement Linux - srv-smb

## Informations machine

Hostname : srv-smb  
IP : 192.168.0.2  
OS : Debian 12  

## Installation

Mise à jour des paquets :

apt update 

Installation de l'agent Zabbix :

apt install zabbix-agent -y  

## Configuration

Fichier :

/etc/zabbix/zabbix_agentd.conf

Paramètres :

Server=192.168.0.5  
ServerActive=192.168.0.5  
Hostname=srv-smb  

## Service

Activation et redémarrage :

systemctl enable zabbix-agent  
systemctl restart zabbix-agent  

## Vérification

Port d'écoute :

ss -tulnp | grep 10050  

## Intégration Zabbix

Template :

Linux by Zabbix agent  

## Résultat

- Host ajouté dans Zabbix
- Agent détecté
- ZBX = Vert
- Collecte des métriques opérationnelle

# Déploiement Linux - srv-ftp

## Informations machine

Hostname : srv-ftp  
IP : 192.168.0.1  
OS : Ubuntu Server  

## Installation

Ajout du dépôt officiel Zabbix :

wget https://repo.zabbix.com/...  
dpkg -i zabbix-release...  
apt update  

Installation de l'agent :

apt install zabbix-agent -y  

## Configuration

Fichier :

/etc/zabbix/zabbix_agentd.conf

Paramètres :

Server=192.168.0.5  
ServerActive=192.168.0.5  
Hostname=srv-ftp  

## Activation du service

systemctl enable zabbix-agent  
systemctl restart zabbix-agent  

## Vérification

Commande :

ss -tulnp | grep 10050  

## Intégration Zabbix

Template :

Linux by Zabbix agent  

## Résultat

- Host ajouté dans Zabbix
- Agent détecté
- ZBX = Vert
- Collecte des métriques opérationnelle

### Incident rencontré

Le paquet zabbix-agent était introuvable.

### Correctif appliqué

Ajout du dépôt officiel Zabbix :

wget https://repo.zabbix.com/...
dpkg -i zabbix-release...
apt update

# Déploiement Windows - win-client

## Informations machine

Hostname : PC01  
IP : 192.168.0.3  
OS : Windows 10  

## Installation

Téléchargement :

Zabbix Agent 2 for Windows

Installation en mode MSI.

## Configuration

Fichier :

C:\Program Files\Zabbix Agent 2\zabbix_agent2.conf

Paramètres :

Server=192.168.0.5  
ServerActive=192.168.0.5  
Hostname=PC01  

## Service

Service Windows :

Zabbix Agent 2

Démarrage :

Automatique

## Vérification

Commande PowerShell :

Get-Service "Zabbix Agent 2"

Port :

10050/TCP

## Intégration Zabbix

Template :

Windows by Zabbix agent

Groupe :

Windows Servers

## Résultat

- Host ajouté dans Zabbix
- Agent détecté
- ZBX = Vert
- Collecte des métriques opérationnelle