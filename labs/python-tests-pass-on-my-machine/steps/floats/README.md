# Floats are approximate

A `float` stores numbers in binary, and most decimal fractions, like 0.1, have no exact binary form. Small errors appear, and add up:

    python3 -c "print(0.1 + 0.2)"
    python3 -c "print(0.1 + 0.2 == 0.3)"
    python3 -c "from decimal import Decimal; print(Decimal('0.1') + Decimal('0.2'))"

For money, count whole **cents** in `int`s, or use `decimal.Decimal` built from strings.

## Your task

Write what `python3 -c "print(0.1 + 0.2)"` prints into `notes/float.txt`.
