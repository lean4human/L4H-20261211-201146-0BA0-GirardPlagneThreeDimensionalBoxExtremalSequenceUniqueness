import Mathlib

def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 2 ≤ m →
    let r : ℤ := m
    let length := fun (f : (Fin 3 → ℤ) →₀ ℕ) =>
      f.sum (fun _ n => n)
    let total := fun (f : (Fin 3 → ℤ) →₀ ℕ) =>
      f.sum (fun v n => (n : ℤ) • v)
    let minimalZeroSum := fun (f : (Fin 3 → ℤ) →₀ ℕ) =>
      f ≠ 0 ∧
      (∀ v ∈ f.support, ∀ i : Fin 3, |v i| ≤ r) ∧
      total f = 0 ∧
      (∀ g : (Fin 3 → ℤ) →₀ ℕ, g ≤ f → g ≠ 0 → g ≠ f → total g ≠ 0)
    let transformedConstruction := fun (perm : Equiv.Perm (Fin 3)) (flip : Fin 3 → Bool) =>
      let copies := fun (v : Fin 3 → ℤ) (n : ℤ) =>
        Finsupp.single (fun i : Fin 3 => if flip i then -(v (perm i)) else v (perm i)) n.toNat
      if m % 2 = 0 then
        copies ![-r, -r, -r] (4 * r ^ 3 - 6 * r ^ 2 + 4 * r - 1) +
        copies ![-r, r - 1, r] (4 * r ^ 3 - 4 * r ^ 2 + 2 * r) +
        copies ![r, -(r - 1), r - 1] (4 * r ^ 3 - 2 * r ^ 2 + r) +
        copies ![r - 1, r, -r] (4 * r ^ 3 - 4 * r ^ 2 + r)
      else
        copies ![-r, -r, -r] (4 * r ^ 3 - 8 * r ^ 2 + 5 * r - 2) +
        copies ![-r, r - 1, r] (4 * r ^ 3 - 2 * r ^ 2 + 2 * r) +
        copies ![r, -r, r - 2] (4 * r ^ 3 - 2 * r ^ 2 + r) +
        copies ![r - 1, r, -r] (4 * r ^ 3 - 4 * r ^ 2 + 2 * r)
    ∀ f : (Fin 3 → ℤ) →₀ ℕ,
      (minimalZeroSum f ∧
        ∀ g : (Fin 3 → ℤ) →₀ ℕ, minimalZeroSum g → length g ≤ length f) ↔
      ∃ (perm : Equiv.Perm (Fin 3)) (flip : Fin 3 → Bool),
        f = transformedConstruction perm flip
