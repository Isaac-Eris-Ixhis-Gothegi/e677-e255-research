# Finite E677 ⇒ E255: partial results

**The unrestricted finite implication is open.** This is a working record of partial results and reproducible checks. Nothing here is a proof of the unrestricted implication or a finite counterexample.

A magma is a set with one binary operation `*`. We study:
- **E677:** `x = y * (x * ((y * x) * y))` for every `x,y`.
- **E255:** `((x*x)*x)*x = x` for every `x`.

## Results in this snapshot

| Result | Scope | Verification |
| --- | --- | --- |
| [Quadratic semilinear models](quadratic-semilinear-lean.zip) | Characteristic two with an involutive field automorphism (including quadratic finite-field conjugation); each scalar-affine row independently uses identity or that involution, under the hypotheses in the Lean statement. | Lean 4.19, end-to-end for the stated model. |
| [Regular displacement quotients](regular-displacement-lean.zip) | If an invariant partition has regular effective normalized displacement action, it gives a quasigroup quotient satisfying E255. This is a quotient result, not a lift to the original magma. | Written proof; Lean replay for the core word, additive coset and module elimination lemmas. The passage from the original action to the paired coordinates has not been assembled into one end-to-end Lean theorem. |

The initial snapshot is deliberately small. Additional written results and finite exclusions will be added only with their precise hypotheses and a reproducible proof or checker. “Written proof,” “Lean theorem,” and “finite certificate” mean different things here. We do not infer novelty from failing to find an earlier result.

Each ZIP includes Lean sources, toolchain versions and replay instructions. The [standalone written proof for regular displacement quotients](regular-displacement-proof.md) is also available without unpacking. The [SHA-256 manifest](SHA256SUMS) covers the published proof files.

## Background

- [Equational Theories Project: Equation 677](https://teorth.github.io/equational_theories/blueprint/677-chapter.html)
- [Public Lean conjecture statement](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Other/Equational_Theories_677_255.lean)
- [Independent work on the same problem](https://github.com/Grisha-Pochuev/finite-magma-e677-to-e255) (not affiliated with this repository)

## 中文

这里整理有限 E677 ⇒ E255 的阶段成果。**主猜想尚未解决。** 首批收录特征 2 的二次半线性分支（对应结论已通过 Lean）和正则位移商的结构定理（完整书面证明，核心引理通过 Lean）。商满足 E255 不等于原代数满足 E255。后续增删以提交历史为准。
