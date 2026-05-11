# Agents Zabbix

## Objectif

Installer les agents sur les machines supervisées.

## Machines cibles

- srv-smb
- srv-ftp
- win-client

## Méthode

Linux :
Installation de zabbix-agent.

Windows :
Installation de Zabbix Agent 2.

## Port utilisé

10050

# Agent Linux - srv-smb

## Machine

Nom : srv-smb
IP : 192.168.0.2
OS : Debian 12

## Installation

apt update
apt install zabbix-agent -y

## Configuration

Server=192.168.0.5
ServerActive=192.168.0.5
Hostname=srv-smb

## Service

systemctl enable zabbix-agent
systemctl restart zabbix-agent

## Port

10050/TCP