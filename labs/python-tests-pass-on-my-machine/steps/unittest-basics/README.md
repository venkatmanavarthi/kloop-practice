# Write a test

`unittest` finds tests in files named `test*.py`, in classes that subclass `unittest.TestCase`, in methods whose names start with `test`. Each `assert…` method checks one thing.

    import unittest
    from shop.cart import Cart

    class TestLearn(unittest.TestCase):
        def test_empty_cart_costs_nothing(self):
            self.assertEqual(Cart().total(), 0)

    python -m unittest -v                      # discover and run everything
    python -m unittest tests.test_learn -v     # one file
    ./ci.sh -v                                 # the way CI runs them

## Your task

Add `tests/test_learn.py` with at least one passing test of your own.
