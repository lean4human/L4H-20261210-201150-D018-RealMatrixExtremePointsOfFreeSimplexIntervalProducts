import Mathlib

open scoped BigOperators

abbrev BluhmRealSquareMatrix (n : ℕ) := Matrix (Fin n) (Fin n) ℝ

/-- The scalar slice of the monic diagonal pencil is bounded. -/
def bluhmSimplexPencilBounded {g : ℕ} (S : Fin (g + 1) → Fin g → ℝ) : Prop :=
  ∃ R : ℝ, 0 ≤ R ∧ ∀ x : Fin g → ℝ,
    (∀ r, ∑ j, S r j * x j ≤ 1) → ∀ j, |x j| ≤ R

/-- The simplex coordinates are `some j`, and the interval coordinate is `none`. -/
def bluhmSimplexIntervalLevel {g : ℕ} (S : Fin (g + 1) → Fin g → ℝ)
    (n : ℕ) (X : Option (Fin g) → BluhmRealSquareMatrix n) : Prop :=
  (∀ j, (X j).transpose = X j) ∧
    (∀ r, ((1 : BluhmRealSquareMatrix n) - ∑ j, (S r j) • X (some j)).PosSemidef) ∧
    ((1 : BluhmRealSquareMatrix n) - X none).PosSemidef ∧
    ((1 : BluhmRealSquareMatrix n) + X none).PosSemidef

/-- Every proper real matrix convex decomposition uses equivalent points at the same level. -/
def bluhmRealMatrixExtreme {ι : Type} (K : (n : ℕ) → (ι → BluhmRealSquareMatrix n) → Prop)
    {n : ℕ} (X : ι → BluhmRealSquareMatrix n) : Prop :=
  ∀ (s : ℕ) (d : Fin s → ℕ) (Z : (i : Fin s) → ι → BluhmRealSquareMatrix (d i))
    (V : (i : Fin s) → Matrix (Fin (d i)) (Fin n) ℝ),
    0 < s → (∀ i, 0 < d i) → (∀ i, K (d i) (Z i)) →
    (∀ i, Function.Surjective (fun v : Fin n → ℝ => (V i).mulVec v)) →
    (∑ i, (V i).transpose * V i) = (1 : BluhmRealSquareMatrix n) →
    (∀ j, X j = ∑ i, (V i).transpose * Z i j * V i) →
    ∀ i, d i = n ∧ ∃ U : Matrix (Fin (d i)) (Fin n) ℝ,
      U.transpose * U = (1 : BluhmRealSquareMatrix n) ∧
      U * U.transpose = (1 : BluhmRealSquareMatrix (d i)) ∧
      ∀ j, Z i j = U * X j * U.transpose

/-- The upper-right block of every real dilation within the graded set vanishes. -/
def bluhmRealArvesonExtreme {ι : Type} (K : (n : ℕ) → (ι → BluhmRealSquareMatrix n) → Prop)
    {n : ℕ} (X : ι → BluhmRealSquareMatrix n) : Prop :=
  ∀ (m : ℕ) (Z : ι → BluhmRealSquareMatrix (n + m)),
    0 < m → K (n + m) Z →
    (∀ (j : ι) (a b : Fin n), Z j (Fin.castAdd m a) (Fin.castAdd m b) = X j a b) →
    ∀ (j : ι) (a : Fin n) (b : Fin m), Z j (Fin.castAdd m a) (Fin.natAdd n b) = 0

/-- Bluhm, Evert, Klep, Magron and Nechita, open question after Theorem 4.13, p. 26. -/
def wishpool_target_prop : Prop :=
  ∃ (g : ℕ) (S : Fin (g + 1) → Fin g → ℝ) (n : ℕ)
    (X : Option (Fin g) → BluhmRealSquareMatrix n),
    0 < g ∧ 0 < n ∧ bluhmSimplexPencilBounded S ∧ bluhmSimplexIntervalLevel S n X ∧
    bluhmRealMatrixExtreme (bluhmSimplexIntervalLevel S) X ∧
    ¬ bluhmRealArvesonExtreme (bluhmSimplexIntervalLevel S) X
