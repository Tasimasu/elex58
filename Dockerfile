FROM rockylinux:8

RUN dnf install -y httpd && dnf clean all

COPY elex alexserv alexhint alex.conf /var/www/cgi-bin/
COPY omnidaemon omnidaemon.conf /usr/local/bin/
COPY elex_info.alx elex_resources.ers alex_help.ahx /opt/elex/libraries/
COPY entrypoint.sh /entrypoint.sh

RUN chmod 755 /var/www/cgi-bin/elex \
              /var/www/cgi-bin/alexserv \
              /var/www/cgi-bin/alexhint \
              /usr/local/bin/omnidaemon \
              /entrypoint.sh \
    && mkdir -p /opt/elex/tmp

EXPOSE 80 9229

ENTRYPOINT ["/entrypoint.sh"]
