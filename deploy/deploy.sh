#!/usr/bin/env bash
# Frissítés a szerveren. Futtasd az eduup felhasználóval: sudo -u eduup /var/www/eduup/deploy/deploy.sh
# Az új verzió külön mappában épül, a futó oldalhoz csak a sikeres építés után nyúl.
set -euo pipefail

main() {
  local live=/var/www/eduup
  cd "$live"
  if [ ! -f .env.production ]; then echo "Hiányzik a .env.production" >&2; exit 1; fi
  git pull --ff-only origin master

  local build
  build="$(mktemp -d /tmp/eduup-build.XXXXXX)"
  trap "rm -rf '$build'" EXIT
  git archive HEAD | tar -x -C "$build"
  set -a; . ./.env.production; set +a
  # A NODE_ENV=production mellett az npm ci kihagyná az építéshez kellő csomagokat.
  (cd "$build" && npm ci --include=dev && npm run build)

  # Átmásolás a futó mappa mellé, majd gyors csere. Az előző verzió .previous néven megmarad.
  rm -rf .next.new node_modules.new .next.previous node_modules.previous
  cp -a "$build/.next" .next.new
  cp -a "$build/node_modules" node_modules.new
  if [ -d node_modules ]; then mv node_modules node_modules.previous; fi
  mv node_modules.new node_modules
  if [ -d .next ]; then mv .next .next.previous; fi
  mv .next.new .next

  if sudo -n systemctl restart eduup; then
    echo "Kész."
  else
    echo "Kész az építés. Most futtasd: sudo systemctl restart eduup"
  fi
}

main
exit
