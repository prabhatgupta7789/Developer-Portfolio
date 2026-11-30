# System Profile

| Component | Specification |
| :--- | :--- |
| **CPU Model & Cores** | `[e.g., Intel Core i5-12450H, 8 Cores]` |
| **Total & Available RAM** | `[e.g., 16 GB Total / 8.5 GB Available]` |
| **Primary Storage** | `[e.g., 512 GB NVMe SSD]` |
| **OS & Kernel Version** | `[e.g., Ubuntu 22.04 LTS / Linux 6.5.0]` |

## Binary Number Representation

### Decimal `75` to Binary (Repeated Division by 2)
* `75 ÷ 2 = 37` remainder **1**
* `37 ÷ 2 = 18` remainder **1**
* `18 ÷ 2 = 9` remainder **0**
* `9 ÷ 2 = 4` remainder **1**
* `4 ÷ 2 = 2` remainder **0**
* `2 ÷ 2 = 1` remainder **0**
* `1 ÷ 2 = 0` remainder **1**

Reading the remainders from bottom to top: **`75₁₀ = 1001011₂`**

### Binary `110101` to Decimal (Positional Weight Method)
* `(1 × 2⁵) + (1 × 2⁴) + (0 × 2³) + (1 × 2²) + (0 × 2¹) + (1 × 2⁰)`
* `= 32 + 16 + 0 + 4 + 0 + 1 = 53₁₀`

### Why Computers Use Binary
Computers use binary internally because digital circuits are built from transistors that reliably represent two distinct electrical voltage states—ON (1) and OFF (0)—minimizing noise and hardware errors.
