#!/bin/bash
echo "Arrêt du service juice4halt"
sudo systemctl stop juice4halt.service

echo "Création du service"
sudo cp juice4halt.service /etc/systemd/system
sudo systemctl enable juice4halt.service

echo "création de la commande de reboot"
sudo cp ../bin/rebootj4h /usr/local/bin/rebootj4h
sudo chmod 755 /usr/local/bin/rebootj4h

echo "Démarrage du service"
sudo systemctl start juice4halt.service

sleep 5