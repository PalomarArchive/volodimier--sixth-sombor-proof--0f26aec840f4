# The maximum sixth Sombor index at fixed order

Lean 4.37.0 formalization of the sixth-index part of Tang, Li and Deng's Problem 3. The main result gives the sharp maximum and a unique maximizing graph up to relabeling. The fifth index is outside the scope of this project.

**Status, 18 December 2026.** The proof and documentation were developed with OpenAI ChatGPT and Codex. The results have been machine-checked locally in Lean. No claim of publication priority or peer review is made.

## Result

Fix the number of vertices $n \ge 3$. Choose $k$ hubs. Connect each hub to every other vertex, including all the other hubs. Leave the remaining vertices pairwise nonadjacent. This is the complete split graph $K_k \vee \overline{K}_{n-k}$.

For $D=n-1$ define

$$
A_n(j) = \pi j(n-j)\left(\frac{D^2-j^2}{\sqrt{2}+2\sqrt{D^2+j^2}}\right)^2.
$$

There is exactly one integer $k$ maximizing $A_n(j)$ over $1 \le j < n$. The maximum sixth Sombor index is $A_n(k)$. A graph attains this value exactly when it is a complete split graph of the form above with $k$ hubs. This holds even when disconnected competitors are admitted. The maximizing graph is connected.

For six vertices, two hubs win. There are nine edges. Only the eight edges from hubs to non-hubs contribute, since the hubs have equal degree. The index is about 74.655, compared with about 67.098 for the star.

The connected minimum is zero exactly on regular graphs, as previously proved by Ali et al. For one or two vertices every graph has index zero.

## Read the result

- [Proof.md](Proof.md) gives the argument and explains why there can be no tie.
- [StatementCheck.lean](StatementCheck.lean) rewrites the published problem using a direct sum over unordered edges, the explicit answer, and a connected witness on every given finite vertex set. It checks that this statement follows from the formalization.
- [Sixth.lean](Sixth.lean) gives the main results. Look for `maximum`, `attained`, `unique_best`, `maximizer_iff`, and `unique_maximizer`. The latter compares graphs on different vertex types of equal cardinality.
- [Sixth/Definition.lean](Sixth/Definition.lean) defines the sixth Sombor index, including the factor of π, and proves its equivalence to the normalized score used internally.
- [Sixth/Envelope.lean](Sixth/Envelope.lean) translates the calculus estimate into a bound for integer vertex balances. [Sixth/NoTie.lean](Sixth/NoTie.lean) rules out a tie between consecutive hub counts using rationality and parity.

## Reproduce the verification

With elan, Git and Python 3 installed, run the following in the project directory. The first run downloads the pinned Lean and mathlib dependencies. The cache command limits the download to the imported mathlib modules.

```sh
lake exe cache get $(sed -n 's/^public import \(Mathlib\..*\)$/\1/p' Sixth/*.lean | sort -u)
python3 verify.py
```

The Python script uses only the standard library. It runs a build with warnings treated as errors, checks the public statements and their axioms, then replays the project declarations with the same Lean kernel in a fresh environment containing only external dependencies. It rejects unexpected axioms. The allowed set consists of `propext`, `Classical.choice`, and `Quot.sound`. See [Verification.txt](Verification.txt) for the recorded run. No Palomar or external verification is implied.

## Sources and scope

1. Z. Tang, Q. Li and H. Deng, [Trees with Extremal Values of the Sombor–Index–Like Graph Invariants](https://match.pmf.kg.ac.rs/electronic_versions/Match90/n1/match90n1_203-222.pdf#page=16), MATCH 90 (2023), 203–222. Equation (1) on p. 204 defines the score. Problem (3) on p. 218 asks for both the fifth and sixth indices on connected graphs of given order.
2. A. Ali et al., [Solutions to Some Open Problems About Four Sombor-Index-Like Graph Invariants](https://match.pmf.kg.ac.rs/electronic_versions/Match90/n2/match90n2_505-512.pdf#page=5), MATCH 90 (2023), 505–512. Lemma 2 gives the connected minimum and an upper bound depending on both vertex and edge counts. The edge count varies in the problem studied here.
3. M. Bašić, [Maximum values of the Sombor-index-like graph invariants of trees and connected graphs](https://www.pmf.ni.ac.rs/filomat-content/2024/38-26/38-26-3-24386.pdf#page=10), Filomat 38 (2024), 9043–9053. The closing remarks defer the general sixth-index maximum.
4. M. Bašić, [Extremal values of the Sombor-index-like invariant SO₆ for trees with given order and maximum degree](https://articles.math.cas.cz/10.21136/CMJ.2026.0199-26), Czechoslovak Mathematical Journal, online 15 September 2026. This concerns trees with additional restrictions.

A literature search through 18 December 2026 found no earlier proof of the order-only maximum. This assessment is provisional.
