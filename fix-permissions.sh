#!/bin/bash
set -e

echo "Fixing permissions for Moodle..."
chown -R www-data:www-data /var/www/html/moodle /var/www/moodledata
find /var/www/html/moodle -type d -exec chmod 755 {} \;
find /var/www/html/moodle -type f -exec chmod 644 {} \;
find /var/www/moodledata -type d -exec chmod 770 {} \;
find /var/www/moodledata -type f -exec chmod 660 {} \;

echo "Permissions fixed. Starting Apache..."
exec apache2-foreground
