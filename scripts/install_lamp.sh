#!/bin/bash
set -e

echo "Actualizando paquetes..."
sudo apt update -y

echo "Instalando Apache, MySQL y PHP..."
sudo apt install apache2 mysql-server php libapache2-mod-php php-mysql -y

echo "Habilitando servicios..."
sudo systemctl enable apache2
sudo systemctl start apache2

echo "Configurando firewall..."
sudo ufw allow 'Apache Full'
sudo ufw --force enable

echo "Instalación de la pila LAMP completada correctamente."
