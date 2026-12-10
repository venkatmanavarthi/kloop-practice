set -e
cd "$LAB_DIR"
# The private package index: a folder of wheels.
python - <<'EOF'
import base64, hashlib, os, zipfile

def wheel(name, version, code, requires=()):
    tag = 'py3-none-any'
    dist = f'{name}-{version}.dist-info'
    files = {
        f'{name}.py': code,
        f'{dist}/METADATA': 'Metadata-Version: 2.1\nName: %s\nVersion: %s\n%s' % (name, version, ''.join(f'Requires-Dist: {r}\n' for r in requires)),
        f'{dist}/WHEEL': f'Wheel-Version: 1.0\nGenerator: lab\nRoot-Is-Purelib: true\nTag: {tag}\n',
    }
    record = []
    for path, text in files.items():
        digest = base64.urlsafe_b64encode(hashlib.sha256(text.encode()).digest()).rstrip(b'=').decode()
        record.append(f'{path},sha256={digest},{len(text.encode())}')
    record.append(f'{dist}/RECORD,,')
    files[f'{dist}/RECORD'] = '\n'.join(record) + '\n'
    with zipfile.ZipFile(f'/wheels/{name}-{version}-{tag}.whl', 'w') as z:
        for path, text in files.items():
            z.writestr(path, text)

os.makedirs('/wheels', exist_ok=True)
wheel('shopkit', '1.9', 'def total(items):\n    return sum(p for _, p in items)\n')
wheel('shopkit', '2.0', 'def cart_total(items):\n    """Total of (name, cents) items, in cents."""\n    return sum(p for _, p in items)\n')
wheel('paylib', '1.4', 'def charge(cents):\n    return f"charged {cents} cents"\n', ['shopkit<2'])
wheel('paylib', '1.5', 'def charge(cents):\n    return f"charged {cents} cents"\n', ['shopkit>=2,<3'])
wheel('colorlib', '1.0', 'def green(s):\n    return s\n')
wheel('textfmt', '2.0', 'import colorlib\n\ndef money(cents):\n    return f"${cents / 100:.2f}"\n', ['colorlib>=1'])
wheel('textfmt', '2.1', 'def money(cents):\n    """No longer needs colorlib."""\n    return f"${cents / 100:.2f}"\n')
wheel('textfmt', '3.0', 'def format_money(cents):\n    """3.0: money() was renamed format_money()."""\n    return f"${cents / 100:.2f}"\n')
EOF
cat > /etc/pip.conf <<'EOF'
[global]
no-index = true
find-links = /wheels
disable-pip-version-check = true
EOF
