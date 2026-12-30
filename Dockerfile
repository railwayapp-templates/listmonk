FROM caddy:2.11.9 AS caddy

COPY Caddyfile ./

RUN caddy fmt --overwrite Caddyfile

FROM listmonk/listmonk:v6.2.0

COPY static/ /listmonk/static/

ENV LISTMONK_app__address="127.0.0.1:9000"

RUN apk add --no-cache parallel openssl

COPY --from=caddy /srv/Caddyfile ./
COPY --from=caddy /usr/bin/caddy /usr/bin/caddy

COPY --chmod=755 scripts/* ./

ENTRYPOINT ["/bin/sh"]

CMD ["start.sh"]