
ARG PHP_VERSION
FROM php:${PHP_VERSION}

WORKDIR /var/www/html

# Install cron and other essential dependencies
RUN apt-get update && apt-get install -y procps cron git unzip zip vim && \
    rm -rf /var/lib/apt/lists/*

# Создаём пользователя www с UID=1000, чтобы совпадал с хостом
RUN groupadd -g 1000 www && useradd -u 1000 -ms /bin/bash -g www www

# Выставляем права на storage и bootstrap/cache
# Эти папки будут созданы и настроены до монтирования тома
RUN mkdir -p /var/www/html/storage /var/www/html/bootstrap/cache && \
    chown -R www:www /var/www/html/storage /var/www/html/bootstrap/cache

# Копируем entrypoint скрипт внутрь контейнера
COPY ./.docker/cron/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

# Запускаем контейнер с нашим скриптом
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
