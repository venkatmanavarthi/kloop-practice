set -e
cd "$LAB_DIR"
mkdir -p learn
cat > learn/together.py <<'EOF'
import asyncio
import time


async def fetch(name):
    await asyncio.sleep(1)
    return name


async def main():
    start = time.monotonic()
    print(await asyncio.gather(fetch("a"), fetch("b"), fetch("c")))
    print(f"took {time.monotonic() - start:.1f}s")


asyncio.run(main())
EOF
