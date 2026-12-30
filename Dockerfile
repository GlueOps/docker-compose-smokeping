FROM linuxserver/smokeping@sha256:c5f23a8d4ae609b02180a25d6b76f5667064f084ffdabb6aa98c06fd66d811a0

# Embed SmokePing configuration
COPY smokeping/config/ /config/
COPY smokeping/etc/config /etc/smokeping/config
COPY smokeping/etc/ssmtp.conf /etc/ssmtp/ssmtp.conf

# Create empty Private file if not present (gitignored, may not exist in build context)
RUN touch /config/Private

# Data directory for RRD files
VOLUME /data