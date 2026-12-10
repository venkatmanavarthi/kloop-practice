# The shop's web server: a home page with the shop's name, on port 80.
if [ -z "$SHOP_NAME" ]; then
  echo "web: SHOP_NAME is not set. Start the container with -e SHOP_NAME=..." >&2
  exit 1
fi
mkdir -p /www
echo "<h1>$SHOP_NAME</h1>" > /www/index.html
echo "web: serving $SHOP_NAME on port 80"
exec httpd -f -p 80 -h /www
