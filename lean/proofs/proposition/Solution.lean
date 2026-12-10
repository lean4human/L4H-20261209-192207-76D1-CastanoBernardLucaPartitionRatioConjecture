-- trureturing-ref: 99405ae96806531951571abde8ef6d886ebfaa70
import Target
import D5.S3.Combinatorics.Partitions.CastanoBernardLucaPartitionRatioRefutation

open D5.S3.Combinatorics.Partitions.CastanoBernardLucaPartitionRatioRefutation (coefficient result)

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply result
  intro A hparts hdeletion
  obtain ⟨N, hN⟩ := h 0 A hparts (fun j hj => hdeletion j (by exact_mod_cast hj))
  refine ⟨N, fun n hnN hn hpos hposNext => ?_⟩
  have hposRat : 0 < (coefficient A n : ℚ) := by exact_mod_cast hpos
  have hposNextRat : 0 < (coefficient A (n + 1) : ℚ) := by exact_mod_cast hposNext
  exact hN n hnN hn hposRat hposNextRat
