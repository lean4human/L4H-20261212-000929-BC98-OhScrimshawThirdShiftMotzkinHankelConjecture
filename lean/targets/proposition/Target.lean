import Mathlib

def wishpool_target_prop : Prop :=
  let q : Polynomial ℤ := Polynomial.X
  let t : ℕ → Polynomial ℤ := fun n =>
    (Finset.range (n / 3 + 1)).sum (fun k => q ^ (3 * k))
  let f : ℕ → Polynomial ℤ := fun n =>
    if n % 3 = 0 then
      ((Finset.Icc 1 n).filter (fun k => k % 3 ≠ 1)).sum (fun k => q ^ k)
    else
      (q + 1) * t n
  ∃ motzkin : ℕ → Polynomial ℤ,
    motzkin 0 = 1 ∧
    (∀ n : ℕ,
      motzkin (n + 1) = motzkin n +
        (Finset.univ : Finset (Fin n)).sum (fun k =>
          q ^ (k.val + 1) * motzkin k.val * motzkin (n - k.val - 1))) ∧
    (∀ n : ℕ, 1 ≤ n →
      ∃ (c : ℕ) (g : Polynomial ℤ),
        Matrix.det (Matrix.of (fun i j : Fin n => motzkin (i.val + j.val + 3))) =
          (-1 : Polynomial ℤ) ^ (n / 3) * q ^ c * f n ∧
        (∀ j : ℕ, 0 ≤ g.coeff j) ∧
        (n % 3 = 1 → g = (q + 1) ^ 2 * (t n) ^ 2) ∧
        (n % 3 = 2 → t n ∣ g))
