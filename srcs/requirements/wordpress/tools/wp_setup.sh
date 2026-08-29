#!/bin/sh
set -e

MYSQL_PASSWORD=$(cat /run/secrets/db_password)

echo "Waiting for MariaDB host '$MYSQL_HOST'..."
until mariadb-admin ping -h"$MYSQL_HOST" -P3306 -u"$MYSQL_USER" -p"$MYSQL_PASSWORD" --silent; do
    echo "Waiting for MariaDB service..."
    sleep 2
done

echo "MariaDB is ready!"

cd /var/www/html

if [ ! -f "/var/www/html/wp-config.php" ]; then
    wp core download --path=/var/www/html --allow-root --force
    wp config create \
      --path=/var/www/html \
      --dbname="$MYSQL_DATABASE" \
      --dbuser="$MYSQL_USER" \
      --dbpass="$MYSQL_PASSWORD" \
      --dbhost="$MYSQL_HOST:3306" \
      --allow-root

    wp core install \
      --path=/var/www/html \
      --url="https://$DOMAIN_NAME" \
      --title="$WP_TITLE" \
      --admin_user="$WP_ADMIN_USER" \
      --admin_password="$(cat /run/secrets/wp_admin_password)" \
      --admin_email="$WP_ADMIN_EMAIL" \
      --allow-root

    wp user create \
      --path=/var/www/html \
      "$WP_USER" "$WP_USER_EMAIL" \
      --role=author \
      --user_pass="$(cat /run/secrets/wp_user_password)" \
      --allow-root

	# Configure WordPress to connect to the Redis container
	wp config set WP_REDIS_HOST redis --allow-root
	wp config set WP_REDIS_PORT 6379 --raw --allow-root
	wp config set WP_CACHE true --raw --allow-root

	# Install and enable the Redis Object Cache plugin
	wp plugin install redis-cache --activate --allow-root
	wp redis enable --allow-root
fi

chown -R www-data:www-data /var/www/html
exec php-fpm8.2 --nodaemonize
