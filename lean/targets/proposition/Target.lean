import Mathlib

open Matrix Finset
open scoped BigOperators

noncomputable def RedaCooling.tau (P : ℝ) (b : Fin 2) : ℝ := if b = 0 then 1 - P else P
noncomputable def RedaCooling.thermalWeight {N : ℕ} (P : ℝ) (x : Fin N → Fin 2) : ℝ := ∏ j, RedaCooling.tau P (x j)
noncomputable def RedaCooling.rho (N : ℕ) (P : ℝ) : Matrix (Fin N → Fin 2) (Fin N → Fin 2) ℂ :=
  Matrix.diagonal (fun x => (RedaCooling.thermalWeight P x : ℂ))
noncomputable def RedaCooling.population {N : ℕ} (A : Matrix (Fin N → Fin 2) (Fin N → Fin 2) ℂ)
    (α : Fin N) : ℂ := ∑ x, if x α = 1 then A x x else 0
noncomputable def RedaCooling.coherence {N : ℕ} (A : Matrix (Fin N → Fin 2) (Fin N → Fin 2) ℂ)
    (α : Fin N) : ℂ := ∑ x, if x α = 0 then A x (Function.update x α 1) else 0
noncomputable def RedaCooling.feasible (N M : ℕ) (P : ℝ) : Set ℝ :=
  {g | ∃ U, U ∈ Matrix.unitaryGroup (Fin N → Fin 2) ℂ ∧
     ∀ α : Fin N, α.val < M →
       RedaCooling.population (U * RedaCooling.rho N P * star U) α = (g : ℂ) ∧ RedaCooling.coherence (U * RedaCooling.rho N P * star U) α = 0}
noncomputable def RedaCooling.pGlob (N M : ℕ) (P : ℝ) : ℝ := sInf (RedaCooling.feasible N M P)
def wishpool_target_prop : Prop := ∀ N M : ℕ, 2 ≤ M → M + 2 ≤ N → (N, M) ≠ (6, 2) →
  ∀ P₁ : ℝ, 0 < P₁ → P₁ < 1 / 2 → RedaCooling.pGlob N M P₁ < RedaCooling.pGlob (N / M) 1 P₁
