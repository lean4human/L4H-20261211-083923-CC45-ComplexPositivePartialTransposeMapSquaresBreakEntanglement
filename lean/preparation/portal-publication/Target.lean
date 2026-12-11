import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder

/-- The complex PPT-squared conjecture of Matthias Christandl. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 0 < n →
    ∀ (Φ : Matrix (Fin n) (Fin n) ℂ →ₗ[ℂ] Matrix (Fin n) (Fin n) ℂ),
      let amplify (Ψ : Matrix (Fin n) (Fin n) ℂ →ₗ[ℂ] Matrix (Fin n) (Fin n) ℂ)
          (r : ℕ) (P : Matrix (Fin n × Fin r) (Fin n × Fin r) ℂ) :
          Matrix (Fin n × Fin r) (Fin n × Fin r) ℂ :=
        fun a b => Ψ (fun i j => P (i, a.2) (j, b.2)) a.1 b.1
      let choi : Matrix (Fin n × Fin n) (Fin n × Fin n) ℂ :=
        fun a b => Φ (Matrix.single a.1 b.1 1) a.2 b.2
      let choiPT : Matrix (Fin n × Fin n) (Fin n × Fin n) ℂ :=
        fun a b => choi (b.1, a.2) (a.1, b.2)
      let isPPT : Prop :=
        (∀ (r : ℕ), 0 < r →
          ∀ (P : Matrix (Fin n × Fin r) (Fin n × Fin r) ℂ),
            P.PosSemidef → (amplify Φ r P).PosSemidef) ∧
        choiPT.PosSemidef
      isPPT →
        ∀ (r : ℕ), 0 < r →
          ∀ (P : Matrix (Fin n × Fin r) (Fin n × Fin r) ℂ), P.PosSemidef →
            ∃ (k : ℕ) (A : Fin k → Matrix (Fin n) (Fin n) ℂ)
                (B : Fin k → Matrix (Fin r) (Fin r) ℂ),
              (∀ j : Fin k, (A j).PosSemidef ∧ (B j).PosSemidef) ∧
              amplify (Φ ∘ₗ Φ) r P = ∑ j : Fin k, Matrix.kroneckerMap (· * ·) (A j) (B j)
