#!/bin/sh
set -e

# Read secrets
MYSQL_PASSWORD=$(cat /run/secrets/db_password)

# Wait for MariaDB to be ready
until mysqladmin ping -h"$MYSQL_HOST" -P3306 -u"$MYSQL_USER" -p"$MYSQL_PASSWORD" --silent; do
    sleep 1
done

# Full setup only on first start
if [ ! -f "/var/www/html/wp-config.php" ]; then

    # Download WordPress core files
    wp core download \
        --path=/var/www/html \
        --allow-root

    # Create wp-config.php
    wp config create \
        --path=/var/www/html \
        --dbname="$MYSQL_DATABASE:3306" \
        --dbuser="$MYSQL_USER" \
        --dbpass="$MYSQL_PASSWORD" \
        --dbhost="$MYSQL_HOST" \
        --allow-root

    # Install WordPress and create admin user
    wp core install \
        --path=/var/www/html \
        --url="https://$DOMAIN_NAME" \
        --title="$WP_TITLE" \
        --admin_user="$WP_ADMIN_USER" \
        --admin_password="$(cat /run/secrets/wp_admin_password)" \
        --admin_email="$WP_ADMIN_EMAIL" \
        --allow-root

    # Create second WordPress user
    wp user create \
        --path=/var/www/html \
        "$WP_USER" "$WP_USER_EMAIL" \
        --role=author \
        --user_pass="$(cat /run/secrets/wp_user_password)" \
        --allow-root

    # Fix ownership so php-fpm can read/write WordPress files
    chown -R www-data:www-data /var/www/html

fi

# Hand off to php-fpm as PID 1
exec php-fpm8.2 --nodaemonize
