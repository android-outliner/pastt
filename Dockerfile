#FROM php:8.2-apache
FROM php:7.4-apache

# Copy application files to Apache web root
COPY . /var/www/html/

# Set up settings.php from the example file if it doesn't exist
RUN if [ ! -f /var/www/html/includes/settings.php ]; then \
      cp /var/www/html/includes/settings.example.php /var/www/html/includes/settings.php; \
    fi

# Ensure res directory exists and give Apache write permissions
RUN mkdir -p /var/www/html/res && \
    chown -R www-data:www-data /var/www/html/res && \
    chmod -R 775 /var/www/html/res

EXPOSE 80
