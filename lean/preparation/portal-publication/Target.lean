import Mathlib

open scoped BigOperators Matrix.Norms.L2Operator

inductive WishpoolSchattenExponent
  | finite (p : ℝ)
  | infinity

private abbrev WishpoolSchattenMatrix (N : ℕ) := Matrix (Fin N) (Fin N) ℝ

private def wishpoolSchattenAtLeast (lower : ℝ) : WishpoolSchattenExponent → Prop
  | .finite p => lower ≤ p
  | .infinity => True

private noncomputable def wishpoolSchattenSingularValue {N : ℕ}
    (A : WishpoolSchattenMatrix N) (j : ℕ) : ℝ :=
  ((Matrix.toEuclideanCLM (n := Fin N) (𝕜 := ℝ) A).toLinearMap.singularValues j : ℝ)

private noncomputable def wishpoolSchattenGauge {N : ℕ} :
    WishpoolSchattenExponent → WishpoolSchattenMatrix N → ℝ
  | .finite p => fun A => (∑ j ∈ Finset.range N, wishpoolSchattenSingularValue A j ^ p) ^ (1 / p)
  | .infinity => fun A => ‖A‖

private noncomputable def wishpoolGelfandNumber (N n : ℕ) (p : ℝ)
    (q : WishpoolSchattenExponent) : ℝ :=
  ⨅ F : {F : Submodule ℝ (WishpoolSchattenMatrix N) // N ^ 2 - Module.finrank ℝ F < n},
    ⨆ A : {A : WishpoolSchattenMatrix N // A ∈ F.1 ∧ wishpoolSchattenGauge (.finite p) A ≤ 1},
      wishpoolSchattenGauge q (A : WishpoolSchattenMatrix N)

def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧ c < 1 ∧
    ∀ (p : ℝ) (q : WishpoolSchattenExponent),
      0 < p → p ≤ 1 → wishpoolSchattenAtLeast 2 q →
      ∃ K : ℝ, 0 < K ∧
        ∀ N n : ℕ, 0 < N → 1 ≤ n → (n : ℝ) ≤ (1 - c) * (N : ℝ) ^ 2 →
          K * (min 1 ((N : ℝ) / (n : ℝ))) ^ (1 / p - 1 / 2) ≤
            wishpoolGelfandNumber N n p q
