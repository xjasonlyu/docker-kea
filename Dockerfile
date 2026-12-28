FROM alpine:3.25.1

RUN apk add --no-cache \
        kea-dhcp4 \
        kea-dhcp6 \
        libcap-setcap \
    && setcap \
        cap_net_bind_service,cap_net_raw=+ep /usr/sbin/kea-dhcp4 \
        cap_net_bind_service,cap_net_raw=+ep /usr/sbin/kea-dhcp6 \
    && apk del libcap-setcap \
    && install -d -m 750 -o kea -g kea /run/kea

ENV KEA_PIDFILE_DIR=/dev/shm

USER kea

CMD ["kea-dhcp4", "-c", "/etc/kea/kea-dhcp4.conf"]
