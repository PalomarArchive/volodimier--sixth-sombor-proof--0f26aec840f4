# The maximum sixth Sombor index at fixed order

[Paper (PDF)](paper/main.pdf) · [LaTeX source](paper/main.tex) · [Formal statements](Challenge.lean) · [Proofs](Solution.lean) · [Verification report](Palomar-Checks.txt)

Lean 4.37.0 formalization of the sixth-index part of Tang, Li and Deng's Problem 3. The main result gives the sharp maximum and a unique maximizing graph up to relabeling. The fifth index is outside the scope of this project.

**Status, 18 December 2026.** All seven statements passed the local Lean and Comparator checks described below. Registration and editorial review are separate steps. The project makes no claim to priority.

The maintainer `volodimier` initiated and directed the project. OpenAI ChatGPT and Codex agents developed and reviewed the mathematical argument, wrote the proof code, searched for earlier results and drafted the manuscript. The paper has not undergone independent human peer review.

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

- [The six-page paper](paper/main.pdf) presents the proof, a worked example with six vertices, and the formalization. [Build instructions](paper/README.md) accompany the source.
- [Proof.md](Proof.md) gives the argument and explains why there can be no tie.
- [StatementCheck.lean](StatementCheck.lean) rewrites the published problem using a direct sum over unordered edges, the explicit answer, and a connected witness on each finite vertex set of size $n \ge 3$. It checks that this statement follows from the formalization.
- [Sixth.lean](Sixth.lean) gives the main results. Look for `maximum`, `attained`, `unique_best`, `maximizer_iff`, and `unique_maximizer`. The latter compares graphs on different vertex types of equal cardinality.
- [Sixth/Definition.lean](Sixth/Definition.lean) defines the sixth Sombor index, including the factor of π, and proves its equivalence to the normalized score used internally.
- [Sixth/Envelope.lean](Sixth/Envelope.lean) translates the calculus estimate into a bound for integer vertex balances. [Sixth/NoTie.lean](Sixth/NoTie.lean) rules out a tie between consecutive hub counts using rationality and parity.

## Palomar submission

[Challenge.lean](Challenge.lean) states the result using only Mathlib imports. Each of its seven intentional `sorry` placeholders marks a statement for Comparator. All definitions are complete. [Solution.lean](Solution.lean) imports the proofs without importing the Challenge. The solution and its proof dependencies contain no placeholders.

The root [comparator.json](comparator.json) lists the targets below in the namespace `SixthSombor`. The [formalization metadata](formalization.yaml) identifies the sources, scope, AI contributions and review status.

| Target | Claim |
| --- | --- |
| `unique_hub_count` | For $n \ge 3$ exactly one integer maximizes the formula. |
| `maximum` | The formula bounds every graph of order $n \ge 3$. Equality characterizes the complete split graph with the optimizing number of hubs. |
| `attained` | A connected graph realizes the maximum on every vertex set of size $n \ge 3$. |
| `unique_maximizer` | For $n \ge 3$, any two graphs that each match or exceed every connected competitor of that order are isomorphic. |
| `minimum` | On connected graphs the index is nonnegative, with equality precisely for regular graphs. |
| `attained_minimum` | A connected graph of index zero exists on every nonempty finite vertex set. |
| `small_order` | Every simple graph on at most two vertices has index zero. |

Use the [Palomar submission form](https://submit.palomar-registry.org/) with `volodimier/sixth-sombor-proof` and the full 40-character SHA of the desired public commit. All optional path fields use the [standard defaults](https://palomar-registry.org/how-to-submit). The project sits at the repository root. This is a separate formalization from the triplet Sombor project.

## Reproduce the verification

With elan, Git and Python 3 installed, run the following in the project directory. The first run downloads the pinned Lean and mathlib dependencies. The cache command limits the download to the imported mathlib modules.

```sh
lake exe cache get $(sed -n 's/^public import \(Mathlib\..*\)$/\1/p' Sixth/*.lean | sort -u)
python3 verify.py
```

The Python script uses only the standard library. It runs a build with warnings treated as errors, checks the public statements and their axioms, then replays the project declarations with the same Lean kernel in a fresh environment containing only external dependencies. It rejects unexpected axioms. The allowed set consists of `propext`, `Classical.choice`, and `Quot.sound`. See [Verification.txt](Verification.txt) for the recorded run. The expected warnings during the separate Challenge build identify the seven specification placeholders. The clean proof build, axiom checks and replay include the proved Solution.

### Comparator and independent checkers

In a separate fresh checkout on Linux, with bubblewrap available and user namespaces enabled, run the standard comparison as an unprivileged user before creating a local `.lake` directory.

```sh
lake comparator --config comparator.json --paranoid
```

The [local preflight report](Palomar-Checks.txt) records the metadata checks, dependency and import audits, positive and negative controls, and hashes of the verified inputs and exports. The local host blocked Comparator's nested sandbox. We ran its comparison of separate exports inside an outer bubblewrap sandbox with socket creation blocked. Comparator and Lean's default kernel accepted the proofs. Five other checkers accepted the same Solution export, including con-ron, NanoDa, con-leche, leanchecker-paranoid and lean4lean. The report preserves the sandbox warning. Palomar conducts its own verification on the submitted commit.

## Sources and scope

1. Z. Tang, Q. Li and H. Deng, [Trees with Extremal Values of the Sombor–Index–Like Graph Invariants](https://match.pmf.kg.ac.rs/electronic_versions/Match90/n1/match90n1_203-222.pdf#page=16), MATCH 90 (2023), 203–222. Equation (1) on p. 204 defines the score. Problem (3) on p. 218 asks for both the fifth and sixth indices on connected graphs of given order.
2. A. Ali et al., [Solutions to Some Open Problems About Four Sombor-Index-Like Graph Invariants](https://match.pmf.kg.ac.rs/electronic_versions/Match90/n2/match90n2_505-512.pdf#page=5), MATCH 90 (2023), 505–512. Lemma 2 gives the connected minimum and an upper bound depending on both vertex and edge counts. The edge count varies in the problem studied here.
3. M. Bašić, [Maximum values of the Sombor-index-like graph invariants of trees and connected graphs](https://www.pmf.ni.ac.rs/filomat-content/2024/38-26/38-26-3-24386.pdf#page=10), Filomat 38 (2024), 9043–9053. The closing remarks defer the general sixth-index maximum.
4. M. Bašić, [Extremal values of the Sombor-index-like invariant SO₆ for trees with given order and maximum degree](https://articles.math.cas.cz/10.21136/CMJ.2026.0199-26), Czechoslovak Mathematical Journal, online 15 September 2026. This concerns trees with additional restrictions.
5. I. Gutman, [Sombor indices – back to geometry](https://doi.org/10.30538/psrp-odam2022.0072), Open Journal of Discrete Applied Mathematics 5(2) (2022), 1–5. This introduces the index and discusses regularity.

A literature search through 18 December 2026 found no earlier proof of the maximum with only the number of vertices fixed. This assessment is provisional.
