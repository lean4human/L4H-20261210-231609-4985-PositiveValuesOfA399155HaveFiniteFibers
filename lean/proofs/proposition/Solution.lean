-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Arith.Primes.PrimeFactorSubtractionValueFiniteness

open D5.S3.Arith.Primes.PrimeFactorSubtractionValueFiniteness
open D5.S3.ArithUnits.CenteredReducedResidueProgressions (GreatestPrimeFactor)

private theorem stepsSmallest_eq_upstream (n : ℕ) :
    wishpool_target_prop.stepsSmallest n = stepsSmallest n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n < 2
    · rw [wishpool_target_prop.stepsSmallest, stepsSmallest] <;> simp only [dif_pos hn]
    · have hlt : n - n.minFac < n := Nat.sub_lt (by omega) (Nat.minFac_pos n)
      rw [wishpool_target_prop.stepsSmallest, stepsSmallest] <;>
        simp only [dif_neg hn, ih _ hlt]

private theorem stepsLargest_eq_upstream (n : ℕ) :
    wishpool_target_prop.stepsLargest n = stepsLargest n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n < 2
    · rw [wishpool_target_prop.stepsLargest, stepsLargest] <;> simp only [dif_pos hn]
    · have hfactor : GreatestPrimeFactor n = wishpool_target_prop.GreatestPrimeFactor n := rfl
      have hpos : 0 < wishpool_target_prop.GreatestPrimeFactor n := by
        change 0 < n.primeFactors.sup id
        obtain ⟨p, hp⟩ := Nat.nonempty_primeFactors.mpr (by omega : 1 < n)
        exact lt_of_lt_of_le (Nat.prime_of_mem_primeFactors hp).pos (Finset.le_sup (f := id) hp)
      have hlt : n - wishpool_target_prop.GreatestPrimeFactor n < n :=
        Nat.sub_lt (by omega) hpos
      rw [wishpool_target_prop.stepsLargest, stepsLargest] <;>
        simp only [dif_neg hn, hfactor, ih _ hlt]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  simpa only [claim, a, ← stepsSmallest_eq_upstream, ← stepsLargest_eq_upstream] using result
