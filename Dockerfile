FROM alpine:3.20
RUN apk add --no-cache curl unzip ca-certificates \
  && curl -fsSL -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/download/v26.11.9/Xray-linux-64.zip \
  && mkdir -p /app \
  && unzip -o /tmp/xray.zip -d /app \
  && chmod +x /app/xray \
  && rm /tmp/xray.zip
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh
EXPOSE 3000
CMD ["/app/entrypoint.sh"]
