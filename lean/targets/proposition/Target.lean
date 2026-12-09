import Mathlib

open scoped BigOperators

abbrev DivianszkySymmetricEfficiency.Vec3 := Fin 3 → ℝ

noncomputable def DivianszkySymmetricEfficiency.dot
    (u v : DivianszkySymmetricEfficiency.Vec3) : ℝ :=
  ∑ i, u i * v i

noncomputable def DivianszkySymmetricEfficiency.norm
    (v : DivianszkySymmetricEfficiency.Vec3) : ℝ :=
  Real.sqrt (DivianszkySymmetricEfficiency.dot v v)

noncomputable def DivianszkySymmetricEfficiency.sign (b : Bool) : ℝ :=
  if b = true then 1 else -1

/-- The one-bit bound from Eq. (12), in the grouped form of Eq. (14). -/
noncomputable def DivianszkySymmetricEfficiency.L2
    {n m : ℕ} (M : Matrix (Fin n) (Fin m) ℝ) : ℝ :=
  sSup {z : ℝ | ∃ a : Fin n → Bool,
    z = ∑ c : Bool, ∑ y, |∑ x, if a x = c then M x y else 0|}

/-- The sum of the witness coefficients from Eq. (20). -/
noncomputable def DivianszkySymmetricEfficiency.S
    {n m : ℕ} (M : Matrix (Fin n) (Fin m) ℝ) : ℝ :=
  ∑ x, ∑ y, M x y

/-- The rank-one projective qubit value from Eq. (8). -/
noncomputable def DivianszkySymmetricEfficiency.q
    {n m : ℕ} (M : Matrix (Fin n) (Fin m) ℝ) : ℝ :=
  sSup {z : ℝ |
    ∃ (a : Fin n → DivianszkySymmetricEfficiency.Vec3)
      (v : Fin m → DivianszkySymmetricEfficiency.Vec3),
      (∀ x, DivianszkySymmetricEfficiency.norm (a x) = 1) ∧
      (∀ y, DivianszkySymmetricEfficiency.norm (v y) = 1) ∧
      z = ∑ x, ∑ y, M x y * DivianszkySymmetricEfficiency.dot (a x) (v y)}

/-- The value from Eq. (19), with positive denominators and arbitrary
positive finite witness dimensions. -/
noncomputable def DivianszkySymmetricEfficiency.KD : ℝ :=
  sSup {r : ℝ |
    ∃ n m : ℕ, 0 < n ∧ 0 < m ∧
      ∃ M : Matrix (Fin n) (Fin m) ℝ,
        DivianszkySymmetricEfficiency.S M < DivianszkySymmetricEfficiency.L2 M ∧
        r = (DivianszkySymmetricEfficiency.q M - DivianszkySymmetricEfficiency.S M) /
          (DivianszkySymmetricEfficiency.L2 M - DivianszkySymmetricEfficiency.S M)}

/-- The output none records a failed detection. The binary measurement on
success has observable with Bloch coefficients t and v. -/
noncomputable def DivianszkySymmetricEfficiency.lossyTable
    {n m : ℕ} (η : ℝ) (a : Fin n → DivianszkySymmetricEfficiency.Vec3)
    (t : Fin m → ℝ) (v : Fin m → DivianszkySymmetricEfficiency.Vec3) :
    Fin n → Fin m → Option Bool → ℝ :=
  fun x y outcome =>
    match outcome with
    | none => 1 - η
    | some b =>
      η * (1 + DivianszkySymmetricEfficiency.sign b *
        (t y + DivianszkySymmetricEfficiency.dot (a x) (v y))) / 2

/-- A deterministic strategy sends one bit and returns one of three outputs. -/
abbrev DivianszkySymmetricEfficiency.Strategy (n m : ℕ) :=
  (Fin n → Bool) × (Bool → Fin m → Option Bool)

/-- Classical simulation by shared randomness over deterministic one-bit strategies. -/
def DivianszkySymmetricEfficiency.IsClassical
    {n m : ℕ} (p : Fin n → Fin m → Option Bool → ℝ) : Prop :=
  ∃ w : DivianszkySymmetricEfficiency.Strategy n m → ℝ,
    (∀ s, 0 ≤ w s) ∧ (∑ s, w s = 1) ∧
    (∀ x y b, p x y b =
      ∑ s, w s * (if s.2 (s.1 x) y = b then 1 else 0))

/-- The infimum of efficiencies that allow a nonclassical table when
failures are recorded and the successful binary measurements are arbitrary. -/
noncomputable def DivianszkySymmetricEfficiency.threshold : ℝ :=
  sInf {η : ℝ | 0 ≤ η ∧ η ≤ 1 ∧
    ∃ n m : ℕ, 0 < n ∧ 0 < m ∧
      ∃ (a : Fin n → DivianszkySymmetricEfficiency.Vec3)
        (t : Fin m → ℝ) (v : Fin m → DivianszkySymmetricEfficiency.Vec3),
        (∀ x, DivianszkySymmetricEfficiency.norm (a x) ≤ 1) ∧
        (∀ y, |t y| + DivianszkySymmetricEfficiency.norm (v y) ≤ 1) ∧
        ¬ DivianszkySymmetricEfficiency.IsClassical
          (DivianszkySymmetricEfficiency.lossyTable η a t v)}

/-- The sharpness question in the final sentence of the paragraph after Eq. (38). -/
def wishpool_target_prop : Prop :=
  DivianszkySymmetricEfficiency.threshold = 1 / DivianszkySymmetricEfficiency.KD
