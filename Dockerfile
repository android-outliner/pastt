FROM php:7.4-apache

# Suppress legacy PHP 5 notices and deprecation warnings
RUN echo "error_reporting = E_ALL & ~E_NOTICE & ~E_DEPRECATED & ~E_STRICT" > /usr/local/etc/php/conf.d/error-reporting.ini && \
    echo "display_errors = Off" >> /usr/local/etc/php/conf.d/error-reporting.ini

COPY . /var/www/html/

# Set up settings.php from the example file if it doesn't exist
RUN if [ ! -f /var/www/html/includes/settings.php ]; then \
      cp /var/www/html/includes/settings.example.php /var/www/html/includes/settings.php; \
    fi

RUN mkdir -p /var/www/html/res && \
    chown -R www-data:www-data /var/www/html/res && \
    chmod -R 775 /var/www/html/res

EXPOSE 80
