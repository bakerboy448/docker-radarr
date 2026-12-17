#!/usr/bin/env bash

# Honor UMASK like the hotio and linuxserver images
umask "${UMASK:-022}"

exec \
    /app/radarr/bin/Radarr \
        --nobrowser \
        --data=/config \
        "$@"
