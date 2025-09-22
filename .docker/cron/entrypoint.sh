#!/bin/bash
set -e

# Все действия, требующие root, выполняем здесь
# Убедимся, что права на папки storage и cache установлены корректно
chown -R www:www /var/www/html/storage /var/www/html/bootstrap/cache

# Устанавливаем cron-задачу для пользователя www
#echo "* * * * * www cd /var/www/html && /usr/local/bin/php artisan schedule:run >> /var/log/cron.log 2>&1" > /etc/cron.d/laravel
echo "* * * * * www cd /var/www/html && /usr/local/bin/php artisan schedule:run" > /etc/cron.d/laravel

chmod 0644 /etc/cron.d/laravel

# Запускаем демон cron в режиме foreground. Это ключевой момент.
# Демон должен работать с правами root, чтобы управлять расписанием.
# Сама задача (artisan schedule:run) будет выполняться от имени пользователя www.
cron -f
