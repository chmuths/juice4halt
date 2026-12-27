Utilisation de juice4halt avec les versions récentes de raspbian

Les scripts avec l'extension .origin ont été réécrits pour être utilisables avec systemd et pinctrl qui est la nouvelle façon d'accéder au GPIO.

## Test

Pour vérifier le bon fonctionnement du service, les logs de systemd ont été mis sur la carte SD.  
Il a fallu forcer le stockage sur carte, sinon par défaut le log est stocké en RAM

sudo mkdir -p /etc/systemd/journald.conf.d
echo -e "[Journal]\nStorage=persistent\nSystemMaxUse=100M" | sudo tee /etc/systemd/journald.conf.d/persistent.conf
sudo systemctl restart systemd-journald
sudo journalctl --flush

Après une coupure, on peut vérifier le fichier de log précédent
journalctl -b -1 | grep -iE "juice4halt|powering down|power off|shutting down"


## Reboot
Pour le reboot, optionnellement taper 
sudo nano /usr/local/bin/rebootj4h

Pour ce faire, le fichier 
