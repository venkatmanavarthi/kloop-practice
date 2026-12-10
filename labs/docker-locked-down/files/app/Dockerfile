FROM busybox:1.36
RUN adduser -D -H -u 1000 app
COPY www/ /www/
COPY admin/ /admin/
COPY entrypoint.sh /entrypoint.sh
CMD ["sh", "/entrypoint.sh"]
