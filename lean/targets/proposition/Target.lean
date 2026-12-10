import Mathlib

abbrev hardinA235280Grid (n k : ℕ) := Fin (n + 1) × Fin (k + 1) → Fin (4 + 1)

def hardinA235280Legal {n k : ℕ} (a : hardinA235280Grid n k) : Prop :=
  ∀ (r : Fin n) (c : Fin k),
    Int.natAbs (((a (r.castSucc, c.castSucc)).val : ℤ) + ((a (r.succ, c.succ)).val : ℤ) -
      (((a (r.castSucc, c.succ)).val : ℤ) + ((a (r.succ, c.castSucc)).val : ℤ))) = 5

noncomputable def hardinA235280Count (n k : ℕ) : ℕ :=
  Nat.card {a : hardinA235280Grid n k // hardinA235280Legal a}

def wishpool_target_prop : Prop :=
  ∀ (n k : ℕ), 0 < n → 0 < k →
    ((hardinA235280Count (n + 9) k : ℤ) =
      (hardinA235280Count (n + 8) k : ℤ) + 15 * (hardinA235280Count (n + 7) k : ℤ)
        - 15 * (hardinA235280Count (n + 6) k : ℤ) - 80 * (hardinA235280Count (n + 5) k : ℤ)
        + 80 * (hardinA235280Count (n + 4) k : ℤ) + 180 * (hardinA235280Count (n + 3) k : ℤ)
        - 180 * (hardinA235280Count (n + 2) k : ℤ) - 144 * (hardinA235280Count (n + 1) k : ℤ)
        + 144 * (hardinA235280Count n k : ℤ)) ∧
    ((hardinA235280Count n (k + 9) : ℤ) =
      (hardinA235280Count n (k + 8) : ℤ) + 15 * (hardinA235280Count n (k + 7) : ℤ)
        - 15 * (hardinA235280Count n (k + 6) : ℤ) - 80 * (hardinA235280Count n (k + 5) : ℤ)
        + 80 * (hardinA235280Count n (k + 4) : ℤ) + 180 * (hardinA235280Count n (k + 3) : ℤ)
        - 180 * (hardinA235280Count n (k + 2) : ℤ) - 144 * (hardinA235280Count n (k + 1) : ℤ)
        + 144 * (hardinA235280Count n k : ℤ))
