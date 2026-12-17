import Mathlib

def GodsilMcKay.LatinRectangle (k n : ℕ) :=
  { R : Fin k → Fin n → Fin n //
    (∀ i, Function.Injective (R i)) ∧ (∀ j, Function.Injective (fun i => R i j)) }

def GodsilMcKay.columnSymbolEdge {k n : ℕ}
    (R : GodsilMcKay.LatinRectangle k n) (c s : Fin n) : Prop :=
  ∃ i : Fin k, R.val i c = s

noncomputable def GodsilMcKay.matchingCount {k n : ℕ}
    (R : GodsilMcKay.LatinRectangle k n) (j : ℕ) : ℕ :=
  Nat.card { M : Finset (Fin n × Fin n) //
    M.card = j ∧
      (∀ e ∈ M, GodsilMcKay.columnSymbolEdge R e.1 e.2) ∧
      Function.Injective (fun e : {p : Fin n × Fin n // p ∈ M} => e.val.1) ∧
      Function.Injective (fun e : {p : Fin n × Fin n // p ∈ M} => e.val.2) }

noncomputable def GodsilMcKay.rookCoefficient {k n : ℕ}
    (R : GodsilMcKay.LatinRectangle k n) (j : ℕ) : ℝ :=
  (-1 : ℝ) ^ j * (GodsilMcKay.matchingCount R j : ℝ)

/-- Newton's identities, storing the power sums through the current degree. -/
noncomputable def GodsilMcKay.rookPowerSum {k n : ℕ}
    (R : GodsilMcKay.LatinRectangle k n) (r : ℕ) : ℝ :=
  let a := GodsilMcKay.rookCoefficient R
  let powers : ℕ → ℕ → ℝ :=
    Nat.rec (motive := fun _ => ℕ → ℝ)
      (fun _ => (n : ℝ))
      (fun m previous j =>
        if j = m + 1 then
          -((m + 1 : ℕ) : ℝ) * a (m + 1) -
            (Finset.range m).sum (fun i => a (i + 1) * previous (m - i))
        else previous j)
  powers r r

noncomputable def GodsilMcKay.returnWalkPolynomial (k r : ℕ) : ℝ :=
  (Finset.range (r + 1)).sum (fun j =>
    (Nat.choose (2 * r) j : ℝ) *
      ((2 * (r : ℝ) - 2 * (j : ℝ) + 1) / (2 * (r : ℝ) - (j : ℝ) + 1)) *
      ((k : ℝ) - 1) ^ j)

noncomputable def GodsilMcKay.epsilon {k n : ℕ}
    (R : GodsilMcKay.LatinRectangle k n) (r : ℕ) : ℝ :=
  (n : ℝ) * GodsilMcKay.returnWalkPolynomial k r - GodsilMcKay.rookPowerSum R r

noncomputable def GodsilMcKay.alternatingCycleCount {k n : ℕ}
    (R : GodsilMcKay.LatinRectangle k n) (m : ℕ) [NeZero m] : ℕ :=
  (Nat.card { f : (Fin m ↪ Fin n) × (Fin m ↪ Fin n) //
    ∀ i : Fin m,
      GodsilMcKay.columnSymbolEdge R (f.1 i) (f.2 i) ∧
        GodsilMcKay.columnSymbolEdge R (f.1 (i + 1)) (f.2 i) }) / (2 * m)

noncomputable def GodsilMcKay.completeBipartiteEmbeddingCount {k n : ℕ}
    (R : GodsilMcKay.LatinRectangle k n) (a b : ℕ) : ℕ :=
  Nat.card { f : (Fin a ↪ Fin n) × (Fin b ↪ Fin n) //
    ∀ (i : Fin a) (j : Fin b), GodsilMcKay.columnSymbolEdge R (f.1 i) (f.2 j) }

/-- Theorem 6.2, with the deletion marked on the author scan. -/
noncomputable def GodsilMcKay.delta {k n : ℕ}
    (R : GodsilMcKay.LatinRectangle k n) : ℝ :=
  let x : ℝ := k
  let y : ℝ := n
  let e4 := GodsilMcKay.epsilon R 4
  let e5 := GodsilMcKay.epsilon R 5
  let e6 := GodsilMcKay.epsilon R 6
  let e7 := GodsilMcKay.epsilon R 7
  e4 / (4 * y ^ 4) - (2 * x - 3) * e4 / (2 * y ^ 5) + e5 / (5 * y ^ 5) +
    (6 * x ^ 2 - 36 * x + 25) * e4 / (4 * y ^ 6) - (x - 2) * e5 / y ^ 6 +
    e6 / (6 * y ^ 6) -
    (2 * x ^ 3 - 44 * x ^ 2 + 107 * x - 45) * e4 / (2 * y ^ 7) +
    (2 * x ^ 2 - 14 * x + 13) * e5 / y ^ 7 -
    (2 * x - 5) * e6 / (2 * y ^ 7) + e7 / (7 * y ^ 7)

/-- Godsil and McKay, Conjecture A, Theorem 6.3 clause. -/
def wishpool_target_prop : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∃ N : ℕ,
    ∀ n k : ℕ, 0 < n → N ≤ n → 5 * k ≤ n →
      ∀ R : GodsilMcKay.LatinRectangle k n,
        let x : ℝ := k
        let y : ℝ := n
        let s : ℝ := GodsilMcKay.alternatingCycleCount R 2
        let h : ℝ := GodsilMcKay.alternatingCycleCount R 3
        let b : ℝ := ((GodsilMcKay.completeBipartiteEmbeddingCount R 2 3 / 12 +
          GodsilMcKay.completeBipartiteEmbeddingCount R 3 2 / 12 : ℕ) : ℝ)
        let approximation := s / y ^ 4 + 2 * (2 * x - 1) * s / y ^ 5 +
          ((10 * x ^ 2 - 4 * x - 11) * s + h - 4 * b) / y ^ 6
        |GodsilMcKay.delta R - approximation| ≤ C * (x / y) ^ 6
