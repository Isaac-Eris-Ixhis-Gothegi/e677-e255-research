# Additional reproducible results on E677

## Research direction and AI contributions

- **Isaac-Eris-Ixhis-Gothegi:** led the project, set research priorities and verification standards, and coordinated the AI collaborators.
- **ChatGPT (皎弥) and OpenAI Codex:** explored proof and construction routes, developed and checked code and formalization, and prepared and verified the artifacts published here.
- **Google Gemini (Task mode, teams Zero and One):** contributed separate investigations of permutation-group and point-stabilizer restrictions, and of nonlinear fiber constructions and computational checks. These are project-level contributions, not a claim that each system produced every result in this supplement.

The discovery of the published counterexamples remains credited to the original sources cited below.

This supplement records two structural results and one scoped exclusion. It does not claim to have discovered the public finite counterexamples to E677 ⇒ E255. See the [original repository overview](README.md) for the main problem, its status and earlier artifacts.

| Result | What was checked |
| --- | --- |
| [Interior replacement and rigidity at order 197](order-197-interior-replacement.md) | The general replacement lemma and the unchanged outside E255 term compile in Lean. A separate exhaustive Python check proves the exterior rigidity and counts 406 automorphisms of the 29-point interior, giving exactly 29!/406 isomorphism types in the family obtained by relabelling that interior. |
| [Displacement product cover and packing](TypedProductCover.lean) | A group-theoretic lemma plus the direct bridge from the original E677 identity for operations of the form a * f(a⁻¹b), with f bijective on a group. Lean verification applies to the stated theorem, not to arbitrary magma operations or a general no-derangement claim. |
| [Exact 31 × 8 chart exclusion](E677-31x8-exclusion.zip) | All 31 fiber permutations are allowed in the specified translation chart with outer map g(d)=1−4d modulo 31. Written reductions plus executable exhaustive enumeration give no counterexample in this chart. This says nothing about all other 248-element magmas or the 31 × 16 chart. |

## Displacement result in words

For a group V and a map T on it put Δ(T) = {v⁻¹T(v) : v in V}. If
`K(w⁻¹ D(w) J(D(w)⁻¹)) = w⁻¹ I(w)`
holds for all w and I is onto, then Δ(J)Δ(K) = V. Indeed, set v = D(w)⁻¹, s = v⁻¹J(v), and u = w⁻¹s. The given equation reads I(w) = s u⁻¹K(u). If I is also one-to-one, the Lean file separately verifies injectivity of the second factor on each fiber of w ↦ s. In particular, for a group translation chart defined by a bijective f and satisfying E677, Δ(f)² = V. This is a necessary condition, not a sufficient one.

The standalone Lean files were replayed with Lean 4.19.0 and [Mathlib c44e0c8](https://github.com/leanprover-community/mathlib4/tree/c44e0c8ee63ca166450922a373c7409c5d26b00b), using `lake env lean /path/to/file.lean` in that checkout. The product-cover and packing lemmas report `propext`; the chart bridge reports `propext` and `Quot.sound`. The ZIP contains the detailed chart assumptions, source code, previous logs and replay command. Chart ZIP SHA-256: `c8b13858c82d63e8253d2f0ff2cf5598eaa1d37f8589d47d372d48dff657b971`.

## Prior work and claims

Credit for the [published order-377 report](https://github.com/teorth/equational_theories/issues/1538) and [published order-197 table](https://eq677.icarm.cloud/magma/d0485e24491000377179b7f66405af09) belongs to their original sources. Order 197 is an upper bound on the minimum, not a claim of minimality. We checked the [ETP public discussion](https://leanprover-community.github.io/archive/stream/458659-Equational/topic/FINITE.3A.20677.20-.3E.20255.html), [related independent project](https://github.com/Grisha-Pochuev/finite-magma-e677-to-e255) and targeted public web and Zenodo queries on 2026-12-08. We did not find the exact 31 × 8 exclusion or the exact fixed-exterior count in the sources reviewed. No claim is made about first use of the general lemmas, exhaustive literature coverage, or publication priority. Earlier or equivalent references are welcome.

本页只收录范围明确、可复跑的成果。原始有限反例由公开来源署名；「查阅范围内未发现相同结论」不表示首创。
