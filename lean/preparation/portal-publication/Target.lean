import Mathlib.Data.Nat.Fib.Zeckendorf
import Mathlib.Tactic

/-- The scores of the current player and the other player. A Fibonacci index
resets to one when its value exceeds the remaining heap. A move swaps turns. -/
def FibonachosA382814.play (n i : ℕ) : ℕ × ℕ :=
  if _hn : n = 0 then (0, 0) else
    let j := if 0 < Nat.fib i ∧ Nat.fib i ≤ n then i else 1
    let q := FibonachosA382814.play (n - Nat.fib j) (j + 1)
    (Nat.fib j + q.2, q.1)
termination_by n
 decreasing_by
  have hp : 0 < Nat.fib (if 0 < Nat.fib i ∧ Nat.fib i ≤ n then i else 1) := by
    split
    · exact (by assumption : 0 < Nat.fib i ∧ Nat.fib i ≤ n).1
    · simp
  exact Nat.sub_lt (Nat.pos_of_ne_zero _hn) hp

/-- The first player starts at Fibonacci index one. -/
def FibonachosA382814.a (n : ℕ) : ℕ := (FibonachosA382814.play n 1).1

/-- The two conjectures in OEIS A382814. The additive inequalities encode
the inclusive Fibonacci bounds over natural numbers. -/
def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 1 ≤ n → (2 * FibonachosA382814.a n = n ↔ n ∈ ({2, 8, 10, 32} : Finset ℕ))) ∧
  (∀ n : ℕ, 32 < n → (n < 2 * FibonachosA382814.a n ↔
    ∃ m : ℕ, Odd m ∧ Nat.fib m ≤ n + 1 ∧ n + 2 ≤ Nat.fib (m + 1)))
