# Vapnik–Chervonenkis Theory — VC-Dimension in q/KDB+

Why VC-dimension decides what a neural network can learn, proved with abstract algebra
(a quotient ring over F2, and the group (Z/2)^m) and checked in plain q.

Read it: https://rohanshiloh.github.io/vc-dimension-q/

| File | What it is |
|---|---|
| `index.html` | the paper: theorems, proofs, figures, labs |
| `vc.q` | shattering, elimination over F2, threshold networks, counting |
| `dump.q` | unit tests; writes `dumpResults.txt` |

Runs on kdb+ 4.0 or later, or KDB-X. No libraries.

```sh
cd ~/Code/vc-dimension-q && q dump.q
```

rohanshiloh@outlook.com
