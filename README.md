# Finite E677 ⇒ E255: partial results

**The finite implication is false.** See [lukasimons’s order-377 report](https://github.com/teorth/equational_theories/issues/1538) and [the order-197 table submitted by David Renshaw](https://eq677.icarm.cloud/magma/d0485e24491000377179b7f66405af09). Order 197 is an upper bound on the minimum possible counterexample order, not a proof of minimality. This repository records our partial results and reproducible checks; it does not claim discovery of the counterexamples.

A magma is a set with one binary operation `*`. We study:
- **E677:** `x = y * (x * ((y * x) * y))` for every `x,y`.
- **E255:** `((x*x)*x)*x = x` for every `x`.

## Results in this snapshot

| Result | Scope | Verification |
| --- | --- | --- |
| [Quadratic semilinear models](quadratic-semilinear-lean.zip) | Characteristic two with an involutive field automorphism (including quadratic finite-field conjugation); each scalar-affine row independently uses identity or that involution, under the hypotheses in the Lean statement. | Lean 4.19, end-to-end for the stated model. |
| [Regular displacement quotients](regular-displacement-lean.zip) | If an invariant partition has regular effective normalized displacement action, it gives a quasigroup quotient satisfying E255. This is a quotient result, not a lift to the original magma. | Written proof; Lean replay for the core word, additive coset and module elimination lemmas. The passage from the original action to the paired coordinates has not been assembled into one end-to-end Lean theorem. |
| [Separated-color repair barrier](separated-colors-repair-barrier.md) | Lower bound on the number of table entries that must change to satisfy E677 in the separated-color family. The reference tables fail E677 and are not counterexamples. | Written proof and [reproducible Python checks](check-repair-barrier.py); not Lean-checked. |

This snapshot is deliberately small. Additional written results and finite exclusions will be added only with their precise hypotheses and a reproducible proof or checker. “Written proof,” “Lean theorem,” and “finite certificate” mean different things here. Known prior work is cited where it applies. When we report that we did not find an earlier statement of a result, that observation is limited to the public sources reviewed, the review date, and the exact result stated. We make no claim of priority.

Each ZIP includes Lean sources, toolchain versions and replay instructions. The [standalone written proof for regular displacement quotients](regular-displacement-proof.md) is also available without unpacking. The [SHA-256 manifest](SHA256SUMS) covers the published proof files.

## Background

- [Equational Theories Project: Equation 677](https://teorth.github.io/equational_theories/blueprint/677-chapter.html)
- [Public Lean conjecture statement](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Other/Equational_Theories_677_255.lean)
- [Independent work on the same problem](https://github.com/Grisha-Pochuev/finite-magma-e677-to-e255) (not affiliated with this repository)

## 中文

这里整理有限 E677 ⇒ E255 的阶段成果。**有限蕴含已被公开反例证伪。** 见 [lukasimons 的 377 元反例报告](https://github.com/teorth/equational_theories/issues/1538)及 [David Renshaw 提交的 197 元乘法表](https://eq677.icarm.cloud/magma/d0485e24491000377179b7f66405af09)。197 是最小反例阶数的上界，不代表已证明最小。 首批收录特征 2 的二次半线性分支（对应结论已通过 Lean）和正则位移商的结构定理（完整书面证明，核心引理通过 Lean）。另有分色构造的修改次数下界（书面证明和可复跑的 Python 检查，尚未用 Lean 验证）；构造本身不满足 E677，不是反例。商满足 E255 不等于原代数满足 E255。已知先例直接引用；若未找到更早的同一结论，只按所查公开资料、查阅日期和结论的具体范围报告，不宣称首创。后续增删以提交历史为准。


## Additional reproducible results

See [the supplemental results and replay instructions](additional-results.md) for the order-197 interior replacement count, the displacement-product cover, and the exact 31 × 8 construction-family exclusion.

[新增成果与复跑说明](additional-results.md)列出了结论范围、验证方式和查重边界。
