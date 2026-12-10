set -e
cd "$LAB_DIR"
printf '#!/usr/bin/env bash\necho hello\n' > hello.sh
chmod +x hello.sh
