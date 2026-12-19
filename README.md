# PC-1584: Disconnectedness of the Julia Connectedness Locus for Complex Quadratic Hénon Maps

This repository provides a complete computer-assisted mathematical resolution of **PC-1584** (*Disconnectedness of the Julia connectedness locus for complex quadratic Hénon maps*), accompanied by a Lean 4.35.0 formalization of supporting reduction lemmas and a self-contained exact integer certificate verifier.

## Main Result

**Theorem.** For $(c, b) \in \mathbb{C}^2$ with $b \ne 0$, define the complex quadratic Hénon map $f_{c,b}(x, y) = (x^2 + c - b y, x)$, with $J_{c,b} = \partial K^+_{c,b} \cap \partial K^-_{c,b}$, and for $b = 0$ take the ordinary Julia set $J_{c,0}$ of $z \mapsto z^2 + c$. Then **every conservative parameter $(c, b)$ with $|b| = 1$ has disconnected $J_{c,b}$**. Consequently, the full connectedness locus
$$\mathcal{M} = \{(c, b) \in \mathbb{C}^2 : J_{c,b} \text{ is connected}\}$$
is **disconnected** in the topology inherited from $\mathbb{C}^2$, separated into the two nonempty disjoint relatively open subsets $\mathcal{M} \cap \{|b| < 1\}$ and $\mathcal{M} \cap \{|b| > 1\}$.

The proof does not assert how many connected components either side has, and applies specifically to the quadratic family rather than arbitrary-degree conservative polynomial automorphisms.

### Proof Architecture (`PROOF.md` & `verify_pc1584.py`)

1. **Both sides nonempty:** The degenerate slice $(0, 0)$ lies in $\mathcal{M} \cap \{|b| < 1\}$, and for sufficiently small $0 < |a| < 1$ the Hubbard–Oberste-Vorth inverse-limit theorem (see also Radu–Tanase, 2016) places $(0, a)$ in $\mathcal{M}$; the linear conjugacy $T_b(x,y)=(y/b, x/b)$ intertwining $f^{-1}_{c,b}$ with $f_{c/b^2, 1/b}$ (`QuadraticDynamics.reverse_identity`) then supplies $(0, 1/a) \in \mathcal{M} \cap \{|b| > 1\}$.
2. **Pointwise saddle obstruction on $|b| = 1$:** Applying Bedford–Smillie VI (`arXiv:math/9612203`, Theorems 0.1, 0.2, 4.11, and 4.12) to the uniform ergodic measure on any periodic saddle orbit (in both forward and backward time) shows that connectedness of $J_{c,b}$ precludes escaping critical points of $G^+$ on every saddle unstable manifold and imposes a strip-area multiplier bound $(q\log|\lambda| - n\log 2)^2 + \operatorname{dist}(q\arg\lambda, 2\pi\mathbb{Z})^2 \le (n\log 2)^2$ (`QuadraticDynamics.exclude_multiplier`).
3. **Analytic cutoff & certified dyadic cover:** Complex conjugation reduces $|b|=1$ to the upper semicircle covered by two rational charts $b = s(1+it)/(1-it)$, $st \in [0, 1]$; period-1 multiplier bounds force $|c| \le 289/64 < 5$, reducing the remaining cylinder to $[-5, 5]^2$ on each chart. An exact dyadic octree partition (512 roots, 2,178 subdivisions, 15,758 terminal closed boxes with exact multiplicity-1 coverage) closes every parameter via either:
   - **7,591 multiplier-exclusion leaves** (periods $n = 1, 2$, exact integer interval enclosures for logs and angles), or
   - **8,167 escaping-tangency leaves** (151,801 exact integer Brouwer row inclusions using backward periodic-saddle contractions of period $1, 2, 3, 6$ and certified forward escape at index $2$–$5$).
4. **Topological separation:** Since $(c, b) \mapsto |b|$ is continuous and omits $1$ on $\mathcal{M}$ while taking values on both sides, $\mathcal{M}$ is disconnected (`QuadraticDynamics.separate`).

## Verification Scope

> **Checker note:** Although the problem index lists `has_checker: true`, no public `Challenge.lean`/`Solution.lean` comparator is specified for this problem. Accordingly, `PC1584.lean` formalizes six supporting algebraic, tangent-propagation, multiplier-exclusion, and topological-separation lemmas (`reverse_identity`, `trace_two`, `ray_bound`, `tangent_from_slopes`, `exclude_multiplier`, and `separate`) rather than a full end-to-end formalization of Bedford–Smillie theory or the box cover. The complete mathematical and computer-assisted proof resides in `PROOF.md` and `verify_pc1584.py`.

## Repository Contents

- `PROOF.md` — Complete self-contained mathematical proof.
- `PC1584.lean` — Lean 4.35.0 / Mathlib formalization of 6 supporting lemmas (zero `sorry`, standard axioms `[propext, Classical.choice, Quot.sound]` only).
- `verify_pc1584.py` — Pure Python 3 standard-library exact integer verifier embedding the 4,282,336-byte decoded certificate (`SHA-256: 07c764158195b83a71c37070c1991e101e61a4760c24d5ce951fb232c34b9ab7`) covering all 15,758 terminal boxes (7,591 multiplier leaves + 8,167 escaping-tangency leaves / 151,801 row inclusions).
- `check_lean.sh`, `lakefile.toml`, `lean-toolchain`, `lake-manifest.json` — Reproducible Lean 4.35.0 build configuration.
- `outputs/verification_output.txt` — Recorded verification transcript.
- `trace/session_trace.jsonl` & `AI_TRAJECTORY.md` — Redacted chronological UTC session trajectory.
- `SHA256SUMS.txt` — SHA-256 manifest of repository artifacts.

## Offline Reproduction

```sh
sh check_lean.sh
python3 -I -B verify_pc1584.py
shasum -a 256 -c SHA256SUMS.txt
```
