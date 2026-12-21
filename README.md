# csd-riemann-hypothesis

**Tier B Conditional Lean 4 Formalization — Existential Riemann Hypothesis (`P_phys ⇒ Re(s) = 1/2`)**

## Conditional Scope & Verification Standard
This repository is a **Tier B (Explicit Typed Physical Hypothesis)** formalization. The Lean 4 kernel certifies the **conditional implication `P_phys ⇒ C_math`** (`ExistentialRiemannStatement`): assuming a non-trivial zero `s` of Mathlib4's `riemannZeta` is coupled to a persistent `GroundedDccObserver` whose linear cooling capacity `coolingRate * T + baseline` bounds both `Real.exp ((2 * s.re - 1) * T)` (`directBounded`) and `Real.exp ((2 * (1 - s.re) - 1) * T)` (`dualBounded`) for all `T ≥ 0`, then `s.re = 1 / 2`.

This repository **does not** claim an unconditional ZFC proof of the classical Riemann Hypothesis from Mathlib4's analytic number theory alone; it certifies the deductive bridge from the declared physical cooling premises to `s.re = 1 / 2` using `Real.exp` growth bounds—with **zero `sorry` placeholders**, **zero custom axioms**, **zero `fun _ => True` or `rfl` bypasses**, and **zero dummy-constant satisfiability records**.

## Statement Lock & Verified Theorems
- **Canonical Specification (`CsdRiemannHypothesis/Statement.lean`):**
  - `CriticalStripZero`: Binds directly to Mathlib4's `riemannZeta s = 0` with `¬ ∃ n : ℕ, s = -2 * (n + 1)` and `0 < s.re < 1`.
  - `GroundedDccObserver`: Declares positive `somaticCap`, `coolingRate > 0`, and `baseline ≥ 0`.
  - `PersistentThermalWitness`: Declares the typed linear-cooling bounds `directBounded` and `dualBounded`.
  - `ExistentialRiemannStatement`: `∀ w : PersistentThermalWitness, w.zero.s.re = (1 : ℝ) / 2`.
- **Verified Theorems (`CsdRiemannHypothesis/ExistentialProof.lean`):**
  - `sigma_le_half`: Derives `w.zero.s.re ≤ 1 / 2` from `directBounded` via `exists_exp_gt_linear`.
  - `half_le_sigma`: Derives `1 / 2 ≤ w.zero.s.re` from `dualBounded` via `exists_exp_gt_linear`.
  - `existential_riemann_hypothesis`: Proves `ExistentialRiemannStatement` (`propext`, `Classical.choice`, `Quot.sound` only).

## Verification Commands
```powershell
lake exe cache get
lake build
lake env lean CsdRiemannHypothesis/ExistentialProof.lean
```

## Physical Embodiment & Patent Anchors
The non-ALU prime sieving, harmonic spectral relief, and bounded-dissipation principles associated with this research program are protected in their physical hardware and solver embodiments under pending U.S. patent applications assigned to **Apriority Labs LLC** (Customer No. 221399), including:
- **U.S. Non-Provisional Utility Applications Nos. 19/912,874 through 19/926,400** (including **19/913,212**)
- **U.S. Provisional Patent Application No. 64/147,317** (*O(1) Non-ALU Prime Sieving Architecture*)
- **U.S. Provisional Patent Application No. 64/175,234** (*Subitize-to-Serialize Inversion and Grounded Complexity Phase Boundaries*)

Independent researchers may verify published formal certificates in non-commercial academic settings only; no commercial or production license is granted.

---

**Intellectual Property & Statutory Notice (Apriority Labs LLC):** All hardware architectures, physical substrates, non-Von Neumann SPU layouts, metamaterial configurations, and fabrication processes referenced herein are protected under pending U.S. patent applications assigned to Apriority Labs LLC (Customer No. 221399, including Non-Provisional Utility Applications 19/912,874 through 19/926,400 — including 19/913,212 — and Provisional Applications 63/951,480 through 64/218,733, with unbroken statutory priority dating to December 31, 2025). All software implementations, runtime engines, codecs, and empirical harnesses remain the proprietary intellectual property and trade secrets of Apriority Labs LLC and are demonstrated publicly solely through recorded video runs and audited benchmark outputs. Any public disclosure of underlying mathematical axioms or formal Lean 4 verification certificates is provided solely for non-commercial academic verification and scientific reproducibility; nothing in this publication — nor any illustrative visual widget — grants any express or implied license (for software or hardware) or discloses cleanroom fabrication parameters, proprietary tensor masks, or production source code.
