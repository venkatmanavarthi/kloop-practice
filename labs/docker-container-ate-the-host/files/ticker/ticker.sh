# Logs every price tick. Chatty: about 300 KB a second.
line="tick: $(head -c 960 /dev/zero | tr '\0' 'p')"
while :; do
  i=0
  while [ "$i" -lt 30 ]; do echo "$line"; i=$((i + 1)); done
  sleep 0.1
done
