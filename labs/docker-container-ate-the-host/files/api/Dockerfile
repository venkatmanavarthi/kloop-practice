FROM busybox:1.36
COPY www/ /www/
RUN chmod +x /www/cgi-bin/report
CMD ["httpd", "-f", "-p", "80", "-h", "/www"]
