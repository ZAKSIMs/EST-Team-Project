FROM httpd:2.4

ENV SITE_VERSION=v1.0
RUN sed -i 's/^Listen 80$/Listen 8080/' /usr/local/apache2/conf/httpd.conf \
 && sed -i 's/^#ServerName www.example.com:80/ServerName localhost/' /usr/local/apache2/conf/httpd.conf \
 && chown -R www-data:www-data /usr/local/apache2/logs
COPY html/ /usr/local/apache2/htdocs/
USER www-data
EXPOSE 8080
