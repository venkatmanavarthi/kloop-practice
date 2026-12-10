set -e
cd "$LAB_DIR"
cat > tests/test_learn.py <<'EOF'
import unittest


class TestLearn(unittest.TestCase):
    def test_addition(self):
        self.assertEqual(1 + 1, 2)
EOF
