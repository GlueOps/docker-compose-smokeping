FROM linuxserver/smokeping@sha256:5a5907841f4a4f5dae037e704f6a9a4483b1db8bf802e99db0c257c7b7ae76c9

# Embed SmokePing configuration
COPY smokeping/config/ /config/
COPY smokeping/etc/config /etc/smokeping/config
COPY smokeping/etc/ssmtp.conf /etc/ssmtp/ssmtp.conf

# Create empty Private file if not present (gitignored, may not exist in build context)
RUN touch /config/Private

# Data directory for RRD files
VOLUME /data