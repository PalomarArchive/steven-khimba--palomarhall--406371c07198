# Weak Hall in Lean

For every real `ε > 0`, this project proves that there is a constant `C > 0`
such that all integers `x` and `y` with `y² ≠ x³` satisfy

`|y² - x³| > C |x|^(1/2 - ε)`.

It also proves a large-input form. For any prescribed real coefficient `A`,
the same lower bound with coefficient `A` holds once `|x|` is sufficiently
large. The threshold may depend on `A` and `ε`.

[Challenge.lean](Challenge.lean) contains the two auditable target statements.
[Solution.lean](Solution.lean) combines the credited reduction from the abc
theorem, its elementary coprime-triple argument, OpenAI's pinned formal proof
of abc, and the large-input corollary. [comparator.json](comparator.json) asks
Palomar to compare both theorems. The permitted axioms are propositional
extensionality, classical choice and quotient soundness.

The weak Hall statement was checked separately by definitional equality
against Formal Conjectures at commit
`9097e2f90e66d2f6244209cb1c07f7120d17ec53`. The solution does not import the
reference declaration. The original standalone proof was audited on Lean
4.34.1. This package ports it to the Palomar-supported Lean 4.35.0-rc2 and
pinned Mathlib revision. Detailed provenance and limitations appear in
[formalization.yaml](formalization.yaml) and [NOTICE](NOTICE).

Run `lake build Challenge Solution` with the pinned Lean toolchain. Palomar's
mechanical workflow performs the authoritative Comparator and axiom checks.
