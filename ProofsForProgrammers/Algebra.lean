import Mathlib

namespace ProofsForProgrammers

/-! Small examples of algebraic proof automation and ordered-ring reasoning. -/

theorem difference_of_squares (a b : ℤ) :
    (a + b) * (a - b) = a ^ 2 - b ^ 2 := by
  ring

theorem real_square_nonnegative (x : ℝ) : 0 ≤ x ^ 2 := by
  exact sq_nonneg x

end ProofsForProgrammers
