"""Prints the cart total and charges it."""
from colorlib import green
from paylib import charge
from shopkit import cart_total
from textfmt import money

items = [("apple", 120), ("pear", 80)]
total = cart_total(items)
print(green(f"Total: {money(total)}"))
print(charge(total))
