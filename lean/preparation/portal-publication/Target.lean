import Mathlib

open scoped BigOperators

/-- Ordered, loopless arcs on the vertex set `Fin n`. -/
abbrev SourceDigraphArc (n : ℕ) := {p : Fin n × Fin n // p.1 ≠ p.2}

/-- A source vertex is the receiver of no arc. -/
def sourceDigraphHasSource {n : ℕ} (A : Finset (SourceDigraphArc n)) : Prop :=
  ∃ i : Fin n, ∀ e ∈ A, e.1.2 ≠ i

/-- Definition 8, using the characterization by Theorem 3. -/
def sourceDigraphPolytope (n : ℕ) : Set (SourceDigraphArc n → ℝ) :=
  convexHull ℝ {x | ∃ A : Finset (SourceDigraphArc n),
    sourceDigraphHasSource A ∧ x = (fun e => if e ∈ A then 1 else 0)}

/-- Definition 13, equations (58)–(60). -/
def sourceDigraphKefalopodaPolytope (n : ℕ) : Set (SourceDigraphArc n → ℝ) :=
  {x | (∀ e, 0 ≤ x e) ∧ (3 ≤ n → ∀ e, x e ≤ 1) ∧
    ∀ (f : Fin n → Fin n) (hf : ∀ i, f i ≠ i), ∑ i, x ⟨(f i, i), hf i⟩ ≤ (n : ℝ) - 1}

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n → sourceDigraphKefalopodaPolytope n = sourceDigraphPolytope n
