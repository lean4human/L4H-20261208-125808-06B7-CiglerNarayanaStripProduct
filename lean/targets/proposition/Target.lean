import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Eval.Defs

open Polynomial

/-- Height after the first k steps, with true denoting an up-step. -/
def CiglerStrip.heightAfter (p : List Bool) (k : ℕ) : ℤ :=
  ((p.take k).map fun b => if b then (1 : ℤ) else -1).sum

/-- Every prefix stays within the strip and the final height is zero. -/
def CiglerStrip.IsStripDyck (h : ℕ) (p : List Bool) : Prop :=
  (∀ k ≤ p.length, 0 ≤ CiglerStrip.heightAfter p k ∧ CiglerStrip.heightAfter p k ≤ h) ∧
    CiglerStrip.heightAfter p p.length = 0

/-- Up-steps weigh one and down-steps weigh the value at their arrival height. -/
noncomputable def CiglerStrip.weight (τ : ℕ → ℤ[X]) (p : List Bool) : ℤ[X] :=
  ((List.range p.length).map fun i =>
    if p.getD i true then 1 else τ (CiglerStrip.heightAfter p (i + 1)).toNat).prod

open Classical in
/-- Sum the weights of all paths of length 2n in the strip. -/
noncomputable def CiglerStrip.stripSum (τ : ℕ → ℤ[X]) (h n : ℕ) : ℤ[X] :=
  ∑ f : Fin (2 * n) → Bool,
    if CiglerStrip.IsStripDyck h (List.ofFn f) then CiglerStrip.weight τ (List.ofFn f) else 0

/-- Arrival weights 1, X, 1, X, and so on. -/
noncomputable def CiglerStrip.tauPlus (k : ℕ) : ℤ[X] :=
  if k % 2 = 0 then 1 else X

/-- Arrival weights 1, X, -1, -X, repeated periodically. -/
noncomputable def CiglerStrip.tauMinus (k : ℕ) : ℤ[X] :=
  if k % 4 = 0 then 1 else if k % 4 = 1 then X else if k % 4 = 2 then -1 else -X

/-- Coefficient of z^N after substituting X^2 and z^2 into the Narayana series. -/
noncomputable def CiglerStrip.lhsCoeff (h N : ℕ) : ℤ[X] :=
  if N % 2 = 0 then (CiglerStrip.stripSum CiglerStrip.tauPlus h (N / 2)).comp (X ^ 2) else 0

/-- Coefficient of z^N in the product of the two signed series. -/
noncomputable def CiglerStrip.rhsCoeff (h N : ℕ) : ℤ[X] :=
  ∑ i ∈ Finset.range (N + 1),
    CiglerStrip.stripSum CiglerStrip.tauMinus h i *
      ((-1) ^ (N - i) * (CiglerStrip.stripSum CiglerStrip.tauMinus h (N - i)).comp (-X))

/-- Cigler's Conjecture 2, equation (79), in arXiv:2608.03363v2. -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 1 ≤ m → ∀ N : ℕ,
    CiglerStrip.lhsCoeff (4 * m) N = CiglerStrip.rhsCoeff (4 * m) N ∧
    CiglerStrip.lhsCoeff (4 * m + 1) N = CiglerStrip.rhsCoeff (4 * m + 1) N
