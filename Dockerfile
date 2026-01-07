FROM n8nio/n8n:latest

COPY --from=alpine:3.23 /sbin/apk /sbin/apk
COPY --from=alpine:3.23 /usr/lib/libapk.so* /usr/lib/

USER root

RUN apk add --no-cache ffmpeg curl python3 py3-pip

USER node