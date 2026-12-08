import Mathlib

/-!
The partition predicates and counting filters are adapted from TrureTuring
(Apache-2.0), commit 6daa4c1eb7e4b9bf2fc02d74c90caca6805d2a29.
The column `k = 0` counts no partitions since parts are positive.
-/

/-- In the increasing list of parts, every part is at least its one-based position. -/
def WisemanA388713.Superdiagonal (parts : List ℕ) : Prop :=
  ∀ i : Fin parts.length, (i : ℕ) + 1 ≤ parts.get i

/-- The initial intervals of the parts have distinct positive representatives. -/
def WisemanA388713.ChoosableInitial (parts : List ℕ) : Prop :=
  ∃ f : Fin parts.length → ℕ, Function.Injective f ∧
    ∀ i, 1 ≤ f i ∧ f i ≤ parts.get i

open scoped Classical in
/-- Superdiagonal reversed partitions of `n` with largest part `k`. -/
noncomputable def WisemanA388713.superdiagonalCount (n k : ℕ) : ℕ :=
  if k = 0 then 0 else
    ((Finset.univ : Finset (Nat.Partition n)).filter
      (fun p => p.parts.sup = k ∧ Superdiagonal (p.parts.sort (· ≤ ·)))).card

open scoped Classical in
/-- Partitions of `n` with largest part `k` and choosable initial intervals. -/
noncomputable def WisemanA388713.choosableCount (n k : ℕ) : ℕ :=
  if k = 0 then 0 else
    ((Finset.univ : Finset (Nat.Partition n)).filter
      (fun p => p.parts.sup = k ∧ ChoosableInitial (p.parts.sort (· ≥ ·)))).card

/-- The equality conjectured in the Comments of OEIS A388713. -/
def wishpool_target_prop : Prop :=
  ∀ n k : ℕ, k ≤ n →
    WisemanA388713.superdiagonalCount n k = WisemanA388713.choosableCount n k
