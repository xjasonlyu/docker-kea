# Kea DHCP Docker Image

Kea is the next generation of DHCP software developed by ISC. It supports both DHCPv4 and DHCPv6 protocols along with their extensions, e.g. prefix delegation and dynamic updates to DNS.

## Running as non-root

Kea runs as the `kea` user (`100:101`) instead of root.

- The configuration files must be readable by this user, and writable if you use the `config-write` command.
- The containers need the `NET_RAW` and `NET_BIND_SERVICE` capabilities, which Docker grants by default. Add them back if you use `cap_drop: ALL`.
- The `no-new-privileges` option is not supported.
