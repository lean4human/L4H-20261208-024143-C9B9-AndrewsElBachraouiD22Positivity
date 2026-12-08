-- trureturing-ref: e06a13acafb2078b0f9de23b9d7aeb845b287ea0
import Target
import D5.S3.Combinatorics.TwoColorPartition.AndrewsElBachraouiThree

open D5.S3.Combinatorics.TwoColorPartition

theorem wishpool_solution : wishpool_target_prop := by
  change ∀ n : ℕ, 0 ≤ AndrewsElBachraouiDefs.dCoeff 2 2 n
  exact AndrewsElBachraouiThree.result
