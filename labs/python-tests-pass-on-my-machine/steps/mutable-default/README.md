# Passes alone, fails together

Someone made `add_item` simpler. Now `test_another_new_cart` fails when you run the whole suite, but passes when you run it on its own:

    python -m unittest tests.test_cart.CartTest.test_another_new_cart

A test that depends on which tests ran before it is a sign of **state shared between calls**.

In Python, a default argument value is created **once**, when the `def` runs, not each time the function is called.

## Your task

1. Run the suite, then the failing test on its own. Compare what `add_item("pear")` returned in each case.
2. Find the state that survives from one call to the next.
3. Fix `shop/cart.py` so that every call without a cart starts a new, empty one. Fix the code, not the tests.
