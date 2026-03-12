#!/bin/bash
apt-get update
apt-get install -y apache2

mkdir -p /var/www/site_08
echo "<h1>Terraform Lab 3 - Variant 08</h1>" > /var/www/site_08/index.html

sed -i 's/80/8000/g' /etc/apache2/ports.conf

cat <<EOF > /etc/apache2/sites-available/site_08.conf
<VirtualHost *:8000>
    ServerName var8.local
    DocumentRoot /var/www/site_08
</VirtualHost>
EOF

a2ensite_08.conf
systemctl restart apache2


