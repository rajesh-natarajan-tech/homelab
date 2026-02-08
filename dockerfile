FROM ubuntu:22.04

RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y bind9 bind9utils && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir -p /var/cache/bind /etc/bind/zones /var/log/named

# Example named.conf.local with dynamic zones
RUN printf '%s\n' \
'include "/etc/bind/named.conf.options";' \
'include "/etc/bind/named.conf.local";' \
> /etc/bind/named.conf

RUN printf '%s\n' \
'options {' \
'  directory "/var/cache/bind";' \
'  listen-on { any; };' \
'  allow-query { any; };' \
'  recursion no;' \
'  dnssec-validation no;' \
'};' \
> /etc/bind/named.conf.options

RUN printf '%s\n' \
'zone "example.com" {' \
'  type master;' \
'  file "/etc/bind/zones/db.example.com";' \
'  allow-update { any; };' \
'};' \
> /etc/bind/named.conf.local

RUN printf '%s\n' \
'$TTL 300' \
'@ IN SOA ns1.example.com. admin.example.com. (' \
'  1 3600 900 604800 300 )' \
'@ IN NS ns1.example.com.' \
'ns1 IN A 127.0.0.1' \
> /etc/bind/zones/db.example.com

EXPOSE 53/udp 53/tcp
CMD ["named", "-g", "-c", "/etc/bind/named.conf"]