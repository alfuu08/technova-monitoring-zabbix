# Restart Zabbix Agent service
Restart-Service "Zabbix Agent 2"

# Verify service
Get-Service "Zabbix Agent 2"

# Verify listening port
netstat -ano | findstr 10050