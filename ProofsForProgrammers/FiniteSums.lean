import Mathlib

namespace ProofsForProgrammers

/-! A finite-sum identity proved from its recurrence, rather than assumed. -/

theorem sum_first_n_odd_numbers (n : ℕ) :
    (∑ k ∈ Finset.range n, (2 * k + 1)) = n ^ 2 := by
  induction n with
  | zero =>
      simp
  | succ n ih =>
      rw [Finset.sum_range_succ, ih]
      calc
        n ^ 2 + (2 * n + 1) = (n + 1) ^ 2 := by ring
        _ = Nat.succ n ^ 2 := by rw [Nat.succ_eq_add_one]

end ProofsForProgrammers
