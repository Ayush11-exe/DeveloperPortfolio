# System Profile

| Component | Specification |
|-----------|---------------|
| CPU Model | Intel(R) Core(TM) Ultra 5 225U |
| CPU Cores | 7 cores per socket, 14 logical CPUs |
| Total RAM | 7.5 GiB |
| Available RAM | 7.0 GiB |
| Primary Storage | 1 TB (virtual disk under WSL2), SSD |
| Operating System | Ubuntu 26.04.1 LTS (running on WSL2) |
| Kernel Version | 6.18.58.1-microsoft-standard-WSL2 |

## Binary Number Representation

### Decimal 75 to binary (repeated division by 2)

| Step | Division | Quotient | Remainder |
|------|----------|----------|-----------|
| 1 | 75 ÷ 2 | 37 | 1 |
| 2 | 37 ÷ 2 | 18 | 1 |
| 3 | 18 ÷ 2 | 9 | 0 |
| 4 | 9 ÷ 2 | 4 | 1 |
| 5 | 4 ÷ 2 | 2 | 0 |
| 6 | 2 ÷ 2 | 1 | 0 |
| 7 | 1 ÷ 2 | 0 | 1 |

Reading the remainders from bottom to top: **75 = 1001011₂**

### Binary 110101 to decimal (positional weights)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|-----|---|---|---|---|---|---|
| Weight | 2⁵ = 32 | 2⁴ = 16 | 2³ = 8 | 2² = 4 | 2¹ = 2 | 2⁰ = 1 |

32 + 16 + 0 + 4 + 0 + 1 = **53**

### Why binary?
Computers use binary because transistors have two reliable states, on and off, which makes hardware simple, fast and resistant to errors.
