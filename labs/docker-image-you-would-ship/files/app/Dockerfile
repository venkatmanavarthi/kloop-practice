FROM busybox:1.36
WORKDIR /app
COPY site/ ./site/
COPY config/ ./config/
COPY start.sh ./
RUN mkdir -p data
EXPOSE 8080
CMD ["./start.sh"]
