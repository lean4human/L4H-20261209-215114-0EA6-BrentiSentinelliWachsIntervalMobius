import Mathlib

/-- With zero-based values, each even value and its in-range successor
    must occur in adjacent positions. -/
def BrentiSentinelliWachs.IsWachs {n : ℕ} (w : Equiv.Perm (Fin n)) : Prop :=
  ∀ a b : Fin n, a.val % 2 = 0 → b.val = a.val + 1 →
    (w.symm a).val + 1 = (w.symm b).val ∨ (w.symm b).val + 1 = (w.symm a).val

/-- The number of entries at least `q` among the first `p` positions. -/
def BrentiSentinelliWachs.prefixRank {n : ℕ}
    (w : Equiv.Perm (Fin n)) (p q : ℕ) : ℕ :=
  (Finset.univ.filter fun i : Fin n => i.val < p ∧ q ≤ (w i).val).card

/-- Strong Bruhat order by the prefix rank criterion. -/
def BrentiSentinelliWachs.BruhatLE {n : ℕ} (u v : Equiv.Perm (Fin n)) : Prop :=
  ∀ p q : ℕ, BrentiSentinelliWachs.prefixRank u p q ≤ BrentiSentinelliWachs.prefixRank v p q

/-- Iterate the Möbius recurrence on the induced Wachs order. The number of
    ambient permutations bounds the length of every strict chain. -/
noncomputable def BrentiSentinelliWachs.mobius {n : ℕ}
    (u v : Equiv.Perm (Fin n)) : ℤ := by
  classical
  let initial : Equiv.Perm (Fin n) → ℤ := fun w => if u = w then 1 else 0
  let step (previous : Equiv.Perm (Fin n) → ℤ) (w : Equiv.Perm (Fin n)) : ℤ :=
    if u = w then 1
    else
      let predecessors := Finset.univ.filter fun z : Equiv.Perm (Fin n) =>
        BrentiSentinelliWachs.IsWachs z ∧ BrentiSentinelliWachs.BruhatLE u z ∧
          BrentiSentinelliWachs.BruhatLE z w ∧ z ≠ w;
      -(predecessors.sum previous)
  exact (Nat.rec (motive := fun _ => Equiv.Perm (Fin n) → ℤ) initial
    (fun _ previous => step previous) (Fintype.card (Equiv.Perm (Fin n)))) v

/-- Brenti–Sentinelli, arXiv:2212.04932v1, Conjecture 6.1. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 0 < n → ∀ u v : Equiv.Perm (Fin n),
    BrentiSentinelliWachs.IsWachs u → BrentiSentinelliWachs.IsWachs v →
    BrentiSentinelliWachs.BruhatLE u v →
    BrentiSentinelliWachs.mobius u v ∈ ({-1, 0, 1} : Set ℤ)
