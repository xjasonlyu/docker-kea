FROM alpine:3.25.1
LABEL org.opencontainers.image.source="https://github.com/xjasonlyu/docker-kea"

RUN apk add --no-cache \
        kea-dhcp4 \
        kea-dhcp6 \
    && mkdir -p -m 750 /run/kea

ENV KEA_PIDFILE_DIR=/dev/shm

CMD ["kea-dhcp4", "-c", "/etc/kea/kea-dhcp4.conf"]
