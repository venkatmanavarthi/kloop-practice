import unittest

from shop.cart import add_item, total


class CartTest(unittest.TestCase):
    def test_add_to_new_cart(self):
        self.assertEqual(add_item("apple", 3), [("apple", 3)])

    def test_another_new_cart(self):
        self.assertEqual(add_item("pear"), [("pear", 1)])

    def test_total(self):
        cart = add_item("apple", 3, [])
        add_item("fig", 2, cart)
        self.assertEqual(str(total(cart)), "4.28")


if __name__ == "__main__":
    unittest.main()
