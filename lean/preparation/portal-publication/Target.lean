import Mathlib

open Set
open scoped BigOperators

universe u v

def wishpool_target_prop : Prop := by
  classical
  let x : Finset (Fin 6) := {0}
  let y : Finset (Fin 6) := {1}
  let a : Finset (Fin 6) := {2}
  let b : Finset (Fin 6) := {3}
  let c : Finset (Fin 6) := {4}
  let d : Finset (Fin 6) := {5}
  let row := fun (H : Finset (Fin 6) → ℝ) (k : ℕ) =>
    let info := fun (P Q W : Finset (Fin 6)) =>
      H (P ∪ W) + H (Q ∪ W) - H W - H (P ∪ Q ∪ W)
    let ingleton := fun P Q =>
      -info x y ∅ + info x y P + info x y Q + info P Q ∅
    let defect := fun Z => info x Z y + info y Z x
    let A := defect a
    let B := defect b
    let S := ingleton a b + ingleton c d + A - B
    let twoPower : ℝ := 2 ^ k
    0 ≤ (twoPower - 1) * S + info x y a +
      ((k : ℝ) * twoPower - (k : ℝ)) * A + (k : ℝ) * twoPower * B
  let finiteEntropy := fun (n : ℕ) (p : (Fin 6 → Fin n) → ℝ) (W : Finset (Fin 6)) =>
    ∑ z : ((i : W) → Fin n),
      Real.negMulLog (∑ ω : Fin 6 → Fin n, if W.restrict ω = z then p ω else 0)
  let nonemptyBlocks := {W : Finset (Fin 6) // W.Nonempty}
  let finiteEntropyVectors := fun (β : ℝ) =>
    {h : nonemptyBlocks → ℝ |
      ∃ (n : ℕ) (p : (Fin 6 → Fin n) → ℝ),
        (∀ ω, 0 ≤ p ω) ∧ (∑ ω, p ω) = 1 ∧
          ∀ W : nonemptyBlocks, h W = (Real.log β)⁻¹ * finiteEntropy n p W.val}
  let entropyAtom := fun (Ω : Type v) (F : Fin 6 → Type u)
      (p : PMF Ω) (f : Ω → ∀ i, F i) (W : Finset (Fin 6)) (z : (i : W) → F i) =>
    Real.negMulLog ((p.map (fun ω => W.restrict (f ω))) z).toReal
  exact ∀ (β : ℝ), 1 < β →
    (∀ (H : Finset (Fin 6) → ℝ), H ∅ = 0 →
      (fun W : nonemptyBlocks => H W.val) ∈ closure (finiteEntropyVectors β) →
      ∀ (k : ℕ), 1 ≤ k → row H k) ∧
    (∀ (Ω : Type v) (F : Fin 6 → Type u) (p : PMF Ω) (f : Ω → ∀ i, F i),
      (∀ W : Finset (Fin 6), Summable (entropyAtom Ω F p f W)) →
      ∀ (k : ℕ), 1 ≤ k →
        row (fun W => (Real.log β)⁻¹ * tsum (entropyAtom Ω F p f W)) k)
