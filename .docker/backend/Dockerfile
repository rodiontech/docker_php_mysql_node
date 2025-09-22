ARG PHP_VERSION
FROM php:${PHP_VERSION}

#FROM php:8.1.6-fpm

WORKDIR /var/www/html


# Install dependencies
RUN apt-get update && apt-get install -y \

    build-essential \
    libpng-dev \
    libjpeg62-turbo-dev \
    libfreetype6-dev \
    locales \
    libonig-dev \
    libzip-dev \
    jpegoptim optipng pngquant gifsicle \
    vim \
    zip unzip \

    git \
    curl && \

    docker-php-ext-install pdo_mysql mbstring zip exif pcntl && \
    docker-php-ext-configure gd --with-freetype --with-jpeg && \
    docker-php-ext-install gd && \

    curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer && \

    # Clear cache
    apt-get clean && rm -rf /var/lib/apt/lists/*


# создаём пользователя www с UID=1000, чтобы совпадал с хостом
RUN groupadd -g 1000 www && useradd -u 1000 -ms /bin/bash -g www www


# выставляем права на storage и bootstrap/cache
# на этапе создания контейнера волумы еще не сбиндились и папок нет - так что их надо создать а  потом прописать права
RUN mkdir -p /var/www/html/storage /var/www/html/bootstrap/cache && \
    chgrp -R www /var/www/html/storage /var/www/html/bootstrap/cache && \
    chmod -R ug+rwx /var/www/html/storage /var/www/html/bootstrap/cache


# Change current user to www
USER www







CMD ["php-fpm"]