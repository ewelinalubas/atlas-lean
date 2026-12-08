# Evaluate

Each evaluation uses a bounded number of RAM, list, formula, or label operations.
Lists and formula subtrees are shared references; these operations do not traverse or copy them.
The successor array is materialized input, and `test` is the unit-cost atom-label interface.
