import Mathlib.Combinatorics.Enumerative.Partition.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Ring.Parity

/-- All parts in weakly decreasing order, with multiplicities. -/
def AndrewsHopkinsExcedanceParity.decreasingParts {n : ℕ}
    (p : Nat.Partition n) : List ℕ :=
  p.parts.sort (· ≥ ·)

/-- The number of one-based positions where a part exceeds its index. -/
def AndrewsHopkinsExcedanceParity.excedances {n : ℕ} (p : Nat.Partition n) : ℕ :=
  (Finset.univ.filter
    (fun i : Fin (AndrewsHopkinsExcedanceParity.decreasingParts p).length =>
      (AndrewsHopkinsExcedanceParity.decreasingParts p).get i > i.val + 1)).card

/-- The number of partitions with an even excedance count. -/
noncomputable def AndrewsHopkinsExcedanceParity.evenCount (n : ℕ) : ℕ := by
  classical
  exact Fintype.card {p : Nat.Partition n // Even (AndrewsHopkinsExcedanceParity.excedances p)}

/-- The number of partitions with an odd excedance count. -/
noncomputable def AndrewsHopkinsExcedanceParity.oddCount (n : ℕ) : ℕ := by
  classical
  exact Fintype.card {p : Nat.Partition n // Odd (AndrewsHopkinsExcedanceParity.excedances p)}

/-- Andrews–Hopkins, the positivity assertion following Corollary 7. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 12 ≤ n →
    AndrewsHopkinsExcedanceParity.evenCount n > AndrewsHopkinsExcedanceParity.oddCount n
