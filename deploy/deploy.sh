#!/usr/bin/env bash
# Frissítés a szerveren. Futtasd az eduup felhasználóval: sudo -u eduup /var/www/eduup/deploy/deploy.sh
set -euo pipefail
cd /var/www/eduup
if [ ! -f .env.production ]; then echo "Hiányzik a .env.production" >&2; exit 1; fi
git pull --ff-only origin master
npm ci
set -a; . ./.env.production; set +a
npm run build
sudo systemctl restart eduup
echo "Kész."
