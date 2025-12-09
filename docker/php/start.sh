#!/bin/bash


echo "Démarrage du conteneur PHP..."
cd /var/www

if [ ! -d "vendor" ]; then
    echo "Installation Composer..."
    composer install --no-interaction --prefer-dist
fi

if [ ! -d "node_modules" ]; then
    echo "Installation NPM..."
    npm install
    npm run build
fi

if [ ! -f ".env" ]; then
    echo "Création du fichier .env..."
    cp .env.example .env
fi

if ! grep -q "APP_KEY=base64:" .env; then
    echo "Génération de la clé Laravel..."
    php artisan key:generate
fi

FIRST_RUN_FLAG="/var/www/storage/first_run.flag"

sleep 10

if [ ! -f "$FIRST_RUN_FLAG" ]; then
    echo "Migrations (premier démarrage)..."
    php artisan migrate:fresh --seed
    touch $FIRST_RUN_FLAG
fi

echo "Permissions..."
chmod -R 777 storage bootstrap/cache

echo "Démarrage de PHP-FPM..."
exec php-fpm
