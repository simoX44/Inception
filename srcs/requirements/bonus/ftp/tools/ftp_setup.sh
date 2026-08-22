#!/bin/bash
set -e

FTP_USER=$(cat /run/secrets/ftp_user 2>/dev/null || echo "${FTP_USER}")
FTP_PASS=$(cat /run/secrets/ftp_password 2>/dev/null || echo "${FTP_PASSWORD}")

if ! id -u "$FTP_USER" >/dev/null 2>&1; then
    echo "Creating FTP user: $FTP_USER"
    adduser --disabled-password --gecos "" "$FTP_USER"
    echo "$FTP_USER:$FTP_PASS" | chpasswd
    usermod -d /var/www/html "$FTP_USER"
fi

chown -R "$FTP_USER:$FTP_USER" /var/www/html
chmod -R 775 /var/www/html

echo "Starting vsftpd..."
exec vsftpd /etc/vsftpd.cnf
