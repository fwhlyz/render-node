FROM alpine:3.20

# Xray-core (pinned official release), downloaded at build time so the
# free instance wakes fast.
RUN apk add --no-cache curl unzip ca-certificates && \
    curl -L -o /tmp/xray.zip "https://github.com/XTLS/Xray-core/releases/download/v25.9.11/Xray-linux-64.zip" && \
    unzip /tmp/xray.zip -d /usr/local/xray && \
    chmod +x /usr/local/xray/xray && \
    rm /tmp/xray.zip

COPY config.template.json /usr/local/xray/config.template.json
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

CMD ["/entrypoint.sh"]
