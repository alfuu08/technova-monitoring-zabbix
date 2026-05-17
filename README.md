# TechNova Monitoring - Zabbix

## Objectif

Mise en place d'une solution de supervision centralisée pour l'infrastructure TechNova.

## Infrastructure supervisée

- srv-smb (Debian 12 - Samba)
- srv-ftp (Ubuntu Server - ProFTPD)
- win-client (Windows 10)
- srv-zabbix (Ubuntu Server 24.04)

## Technologies

- Zabbix 7.0
- MariaDB
- Nginx
- PHP-FPM
- putty
- VMware

## Réseau

- NAT : installation des paquets
- VMnet5 : supervision interne

## Aperçu

### Visual Architecture
![Architecture](screenshots/visual-zabbix.png)

### Dashboard Zabbix
![Dashboard](screenshots/zabbix-dashboard.PNG)

### Hosts supervisés
![Hosts](screenshots/srv-smb-host.png)
![Hosts](screenshots/srv-ftp-host.png)
![Hosts](screenshots/win-host-zabbix.png)

### Alerting
![Alerts](screenshots/trigger-fired.png)
![Alerts](screenshots/trigger-create.png)

### Skills démontrées

- Linux Administration
- Windows Monitoring
- Network Segmentation
- Service Troubleshooting
- Alerting & Monitoring
- Technical Documentation
- Infrastructure Monitoring
- Incident Resolution

## Auteur

Alfousseyni CISSE