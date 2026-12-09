FROM linuxserver/smokeping@sha256:19f8588ebf5669c5b7487c16a8b2694a9c895a70e801709a9f3b8cacddcad9b8

# Embed SmokePing configuration
COPY smokeping/config/ /config/
COPY smokeping/etc/config /etc/smokeping/config
COPY smokeping/etc/ssmtp.conf /etc/ssmtp/ssmtp.conf

# Create empty Private file if not present (gitignored, may not exist in build context)
RUN touch /config/Private

# Data directory for RRD files
VOLUME /data