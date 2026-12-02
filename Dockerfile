FROM linuxserver/smokeping@sha256:f24c7b3cd4d2a4b19edfcf111e03c009df42a504bf4da43dbc52dfb51ffb5851

# Embed SmokePing configuration
COPY smokeping/config/ /config/
COPY smokeping/etc/config /etc/smokeping/config
COPY smokeping/etc/ssmtp.conf /etc/ssmtp/ssmtp.conf

# Create empty Private file if not present (gitignored, may not exist in build context)
RUN touch /config/Private

# Data directory for RRD files
VOLUME /data