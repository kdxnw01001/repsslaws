#!/bin/bash
set -e
source $(dirname "$0")/.env

echo "Creando certificado autofirmado para $SERVER_DOMAIN ..."

sudo openssl req -x509 -nodes -days $SSL_DAYS -newkey rsa:2048 \
  -keyout /etc/ssl/private/apache-selfsigned.key \
  -out /etc/ssl/certs/apache-selfsigned.crt \
  -subj "/C=$COUNTRY/ST=$STATE/L=$CITY/O=$ORG/OU=$ORG_UNIT/CN=$SERVER_DOMAIN/emailAddress=$EMAIL"

echo "Certificado generado correctamente."

echo "Configurando Apache con SSL..."
sudo a2enmod ssl
sudo a2enmod rewrite
sudo a2ensite default-ssl.conf

sudo systemctl reload apache2
echo "Configuración SSL completada correctamente."
