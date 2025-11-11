#!/bin/bash

# Install Zabbix Agent 2
if command -v apt-get &> /dev/null; then
    # Debian/Ubuntu
    wget https://repo.zabbix.com/zabbix/7.0/ubuntu/pool/main/z/zabbix-release/zabbix-release_latest+ubuntu$(lsb_release -rs)_all.deb
    dpkg -i zabbix-release_*.deb
    apt-get update
    apt-get install -y zabbix-agent2
elif command -v yum &> /dev/null; then
    # RHEL/CentOS
    rpm -Uvh https://repo.zabbix.com/zabbix/7.0/rhel/$(rpm -E %rhel)/x86_64/zabbix-release-latest.el$(rpm -E %rhel).noarch.rpm
    yum install -y zabbix-agent2
else
    echo "Unsupported distribution"
    exit 1
fi

# Configure server
sed -i "s/^Server=.*/Server=javert.samothy.net/" /etc/zabbix/zabbix_agent2.conf
sed -i "s/^ServerActive=.*/ServerActive=javert.samothy.net/" /etc/zabbix/zabbix_agent2.conf
sed -i "s/^Hostname=.*/#Hostname=/" /etc/zabbix/zabbix_agent2.conf

# Start and enable service
systemctl restart zabbix-agent2
systemctl enable zabbix-agent2
