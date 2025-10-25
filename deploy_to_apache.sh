#!/bin/bash
# Deploy script untuk memindahkan file ke /var/www/html dan set permission
set -e
echo "Deploying Kurnia Photo Studio to /var/www/html ..."
if [ "$(id -u)" -ne 0 ]; then
  echo "Script ini harus dijalankan sebagai root (sudo)."
  exit 1
fi
mkdir -p /var/www/kurnia_photo
rsync -av --delete ./ /var/www/kurnia_photo/
# copy ke default apache dir
rsync -av --delete /var/www/kurnia_photo/ /var/www/html/
chown -R www-data:www-data /var/www/kurnia_photo /var/www/html
echo "Done. Reloading apache2..."
systemctl reload apache2 || true
echo "Selesai. Buka http://<IP-server>/"
