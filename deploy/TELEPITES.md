# Telepítés Ubuntu VPS-re, Apache mögé

A megoldás: a Next.js alkalmazás a szerveren a 3000-es porton fut (csak helyben elérhető), az Apache fordított proxyként (reverse proxy) kiszolgálja az eduup.hu címet HTTPS-sel. Az adatbázis és a belépés marad a Supabase-en.

## 0. Előfeltételek
- Az `eduup.hu` és a `www.eduup.hu` DNS A rekordja a VPS IP-címére mutat.
- A 80 és a 443 port nyitva van (`sudo ufw allow 'Apache Full'`).
- Kéznél vannak a kulcsok: Supabase URL, publishable key és service role key, Stripe titkos kulcs és webhook titok.

## 1. Csomagok
```bash
sudo apt update
sudo apt install -y git apache2 certbot python3-certbot-apache curl
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt install -y nodejs
node -v   # legalább v20.16
sudo a2enmod proxy proxy_http headers rewrite ssl
```

## 2. Felhasználó és kód
```bash
sudo adduser --system --group --home /var/www/eduup eduup
sudo mkdir -p /var/www/eduup && sudo chown eduup:eduup /var/www/eduup
sudo -u eduup git clone https://github.com/Laxx1986/matekerettsegi-platform.git /var/www/eduup
```
Ha a repó privát, használj deploy kulcsot vagy tokent.

## 3. Környezeti változók
```bash
sudo -u eduup cp /var/www/eduup/deploy/.env.production.example /var/www/eduup/.env.production
sudo -u eduup nano /var/www/eduup/.env.production
sudo chmod 600 /var/www/eduup/.env.production
```

## 4. Első build
```bash
cd /var/www/eduup
sudo -u eduup bash -c 'npm ci && set -a && . ./.env.production && set +a && npm run build'
```

## 5. Szolgáltatás (systemd)
```bash
sudo cp /var/www/eduup/deploy/eduup.service /etc/systemd/system/eduup.service
sudo systemctl daemon-reload
sudo systemctl enable --now eduup
sudo systemctl status eduup
curl -I http://127.0.0.1:3000
```

## 6. Apache és HTTPS
```bash
sudo cp /var/www/eduup/deploy/apache-eduup.conf /etc/apache2/sites-available/eduup.conf
sudo a2ensite eduup
sudo apachectl configtest && sudo systemctl reload apache2
sudo certbot --apache -d eduup.hu -d www.eduup.hu
```
A certbot elkészíti a 443-as konfigot és az átirányítást.

## 7. Külső szolgáltatások beállítása
- **Supabase, Authentication, URL Configuration:** Site URL: `https://eduup.hu`. Redirect URL-ek: `https://eduup.hu/auth/callback` és `https://eduup.hu/jelszo-beallitas`.
- **Stripe webhook:** `https://eduup.hu/api/stripe/webhook`. Az aláírási titkot a `STRIPE_WEBHOOK_SECRET`-be kell másolni, utána `sudo systemctl restart eduup`.
- **Brevo webhook** (ha használod): `https://eduup.hu/api/newsletter/brevo-webhook`.

## 8. Frissítés később
```bash
sudo -u eduup /var/www/eduup/deploy/deploy.sh
```
A script a `sudo systemctl restart eduup` parancsot használja. Ehhez az `eduup` felhasználónak jelszó nélküli sudo kell erre az egy parancsra:
```bash
echo 'eduup ALL=(root) NOPASSWD: /bin/systemctl restart eduup' | sudo tee /etc/sudoers.d/eduup
sudo chmod 440 /etc/sudoers.d/eduup
```

## Ellenőrzés
- `https://eduup.hu` megnyílik, a lakat zöld.
- Belépés és jelszó-visszaállítás működik (a Supabase URL-ek miatt).
- Naplók: `journalctl -u eduup -f` és `/var/log/apache2/eduup-error.log`.

## Megjegyzések
- A napi feladvány generátor a GitHub Actions workflow-ból fut (`.github/workflows/daily-puzzles.yml`), nem a VPS-ről. A GitHub titkoknál (`NEXT_PUBLIC_SUPABASE_URL`, `SUPABASE_SERVICE_ROLE_KEY`) a beállítás még hátra lehet.
- Az `.env.production` értékeit soha ne tedd a repóba.
