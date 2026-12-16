FROM python@sha256:b47659d21a60135f52f162f9a9234784dcef99bdbaf6cd57c8486bfd0eddb29d
LABEL projet="P07" module="Securite des SE"
RUN addgroup -S app && adduser -S -D -H -G app -s /sbin/nologin app \
 && rm -rf /usr/local/lib/python3.13/site-packages/pip* /usr/local/bin/pip* \
 && rm -rf /sbin/apk /usr/sbin/apk /etc/apk /lib/apk /usr/share/apk /var/cache/apk
WORKDIR /app
COPY app.py /app/app.py
RUN mkdir -p /app/data /app/config && chown app:app /app/data
USER app
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s CMD wget -qO- http://127.0.0.1:8080/ >/dev/null || exit 1
CMD ["python", "/app/app.py"]
