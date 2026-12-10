# Three apples cost 0.30000000000000004

The price file got a "cleanup" too, and now `test_total` fails with a total like `4.28` that is somehow not `4.28`.

Floats are binary fractions. Most decimal amounts, like `0.10`, can't be stored exactly, so arithmetic on them drifts by tiny amounts. That's fine for physics and wrong for money.

Python's `decimal.Decimal` stores decimal amounts exactly. Watch out: `Decimal(0.1)` copies the float's error; `Decimal("0.1")` doesn't.

## Your task

1. Run the tests. Then try `python -c "print(0.1 * 3)"`.
2. Find where the prices become floats.
3. Make `total` return an exact `Decimal`, so three apples cost `0.30`. Rounding the result isn't the fix: keep the amounts exact all the way through.
