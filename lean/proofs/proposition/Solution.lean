-- trureturing-ref: 6daa4c1eb7e4b9bf2fc02d74c90caca6805d2a29
import Target
import D5.S1.Words.Compositions.WisemanA388713

theorem wishpool_solution : wishpool_target_prop := by
  intro n k _
  unfold WisemanA388713.superdiagonalCount WisemanA388713.choosableCount
  by_cases hk : k = 0
  · rw [ite_eq_left hk, ite_eq_left hk]
  · rw [ite_eq_right hk, ite_eq_right hk]
    exact D5.S1.Words.Compositions.WisemanA388713.result n k
