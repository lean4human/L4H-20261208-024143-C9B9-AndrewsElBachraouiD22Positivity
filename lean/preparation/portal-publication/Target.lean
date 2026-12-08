import Mathlib.RingTheory.PowerSeries.Basic

open PowerSeries
open scoped BigOperators

/-- The integer power series for `1 / (1 - q^d)` when `d > 0`. -/
noncomputable def andrewsElBachraouiGeometric (d : ℕ) : PowerSeries ℤ :=
  PowerSeries.mk fun t => if d ∣ t then 1 else 0

/-- The coefficient `D'(2,2,n)` in equation (1.3) of arXiv:2507.09276v1.
Terms and factors indexed above `n` cannot affect this coefficient. -/
noncomputable def andrewsElBachraouiD22Coeff (n : ℕ) : ℤ :=
  PowerSeries.coeff n
    (∑ j ∈ Finset.range (n + 1), X ^ (2 * (2 * j + 2)) *
      ∏ i ∈ Finset.range (n + 1),
        ((1 - X ^ (2 * j + 4 + 2 * i)) * (1 - X ^ (2 * j + 6 + 2 * i)) *
          andrewsElBachraouiGeometric (2 * j + 3 + 2 * i) ^ 2))

/-- Andrews and El Bachraoui, §3, Conjecture 3. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 ≤ andrewsElBachraouiD22Coeff n
