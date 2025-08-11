FROM php:8.3-fpm-alpine

# args for user mapping
ARG PUID=1000
ARG PGID=1000

# system deps (include runtime libs for jpeg/freetype)
RUN apk add --no-cache \
    bash shadow curl git unzip libzip-dev oniguruma-dev icu-dev \
    libpng libjpeg-turbo freetype \
    libpng-dev libjpeg-turbo-dev freetype-dev \
    libxml2-dev openssl-dev linux-headers

# php extensions
RUN docker-php-ext-configure gd --with-freetype --with-jpeg \
  && docker-php-ext-install -j$(nproc) \
     bcmath intl mbstring pdo pdo_mysql xml zip gd \
  && apk del --no-cache libpng-dev libjpeg-turbo-dev freetype-dev

# composer
ENV COMPOSER_ALLOW_SUPERUSER=1
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# node + pnpm
RUN apk add --no-cache nodejs npm \
  && npm -g i pnpm@9

# timezone and locale
ENV TZ=UTC

# create user matching host
RUN usermod -u ${PUID} www-data && groupmod -g ${PGID} www-data || true

WORKDIR /var/www/html

# optimize php.ini for dev
RUN cp "$PHP_INI_DIR/php.ini-development" "$PHP_INI_DIR/php.ini" \
  && echo "opcache.enable=0" >> "$PHP_INI_DIR/conf.d/docker-php-dev.ini"

CMD ["php-fpm"] 