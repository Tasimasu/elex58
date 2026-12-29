#!/bin/bash
set -e

# Prepare internal library directory
mkdir -p /libraries

# Link built-in ELEX resources
for f in /opt/elex/libraries/*; do
    ln -sfn "$f" "/libraries/${f##*/}"
done

# Remove obsolete symbolic links
for f in /libraries/*; do
    if [ -L "$f" ] && [ ! -e "$f" ]; then
        rm -- "$f"
    fi
done

# Link external CPI libraries
for f in /host-libraries/*; do
    [ -e "$f" ] || continue
    dest="/libraries/${f##*/}"
    if [ ! -e "$dest" ] && [ ! -L "$dest" ]; then
        ln -s "$f" "$dest"
    fi
done

# Start ELEX data server
/usr/local/bin/omnidaemon -c /usr/local/bin/omnidaemon.conf

# Start Apache
exec /usr/sbin/httpd -DFOREGROUND
