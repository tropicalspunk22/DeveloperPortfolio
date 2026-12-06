## Binary Number Representation

### Decimal 75 to Binary (repeated division by 2)

| Step | Division | Quotient | Remainder |
|------|----------|----------|-----------|
| 1 | 75 ÷ 2 | 37 | 1 |
| 2 | 37 ÷ 2 | 18 | 1 |
| 3 | 18 ÷ 2 | 9 | 0 |
| 4 | 9 ÷ 2 | 4 | 1 |
| 5 | 4 ÷ 2 | 2 | 0 |
| 6 | 2 ÷ 2 | 1 | 0 |
| 7 | 1 ÷ 2 | 0 | 1 |

Read the remainders from bottom to top: **75 (decimal) = 1001011 (binary)**

Check: 64 + 8 + 2 + 1 = 75 ✓

### Binary 110101 to Decimal (positional weight method)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|-----|---|---|---|---|---|---|
| Position weight | 2⁵ = 32 | 2⁴ = 16 | 2³ = 8 | 2² = 4 | 2¹ = 2 | 2⁰ = 1 |
| Value | 32 | 16 | 0 | 4 | 0 | 1 |

Sum: 32 + 16 + 0 + 4 + 0 + 1 = **53**

So **110101 (binary) = 53 (decimal)**

### Why computers use binary

Computers use binary because their circuits have only two reliable states, on and off (high and low voltage), which makes hardware simple, fast and resistant to noise.
