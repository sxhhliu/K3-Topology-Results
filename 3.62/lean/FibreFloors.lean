import SeifertRanks

namespace SeifertRanks.Floors

variable {ι : Type} {ids : List ι} {m : Int}

/-- Each digit 0,...,e-1 occurs r times. -/
def digits (e r : Nat) : List Int :=
  (List.range e).flatMap fun (j : Nat) => List.replicate r (j : Int)

private theorem digit_sum (e r : Nat) :
    2 * (digits e r).sum = ((digits e r).length : Int) * (e - 1 : Int) ∧
    ((digits e r).length : Int) = e * (r : Int) := by
  have add (xs ys : List Int) : (xs ++ ys).sum = xs.sum + ys.sum := by
    induction xs <;> simp_all [Int.add_assoc]
  have rep (x : Int) (n : Nat) : (List.replicate n x).sum = (n : Int) * x := by
    induction n <;> simp_all [List.replicate_succ, Int.add_mul, Int.add_comm]
  induction e with
  | zero => simp [digits]
  | succ e ih =>
    rw [show digits (e+1) r = digits e r ++ List.replicate r (e : Int) by
      simp [digits, List.range_succ], add, rep, List.length_append,
      List.length_replicate, Int.natCast_add, Int.natCast_succ]
    grind

private theorem perm_sum {xs ys : List Int} (h : xs.Perm ys) : xs.sum = ys.sum := by
  induction h <;> simp_all [Int.add_left_comm]

/-- The degree is e*q and the fractional parts are n/(e*d) + digit/e. -/
structure Layer (ι : Type) where
  e : Nat
  q : Int
  n : Int
  d : Int
  digit : ι → Int

namespace Layer

variable {L : Layer ι}

structure Valid (ids : List ι) (L : Layer ι) : Prop where
  order : 0 < (L.e : Int)
  mult : 0 < L.q
  frac : 0 ≤ L.n ∧ L.n < L.d
  uniform : ∃ r, (ids.map L.digit).Perm (digits L.e r)

def term (L : Layer ι) (i : ι) : Int :=
  ((L.e : Int) * L.q * (L.n + L.digit i * L.d)) / (L.d * (L.e : Int))

def branch (L : Layer ι) : Int := (L.e : Int) * L.q - 1
def defect (L : Layer ι) : Int := (L.e : Int) * L.q - L.q
def base (L : Layer ι) : Int := L.q * L.n / L.d

theorem expand (h : Valid ids L) (i : ι) : L.term i = L.base + L.q * L.digit i := by
  have hd := h.frac
  unfold term base
  rw [show (L.e : Int) * L.q * (L.n + L.digit i * L.d) =
      (L.q * L.n + L.q * L.digit i * L.d) * (L.e : Int) by grind,
    Int.mul_ediv_mul_of_pos_left _ _ h.order, Int.add_mul_ediv_right _ _ (by omega)]

theorem base_bounds (h : Valid ids L) : 0 ≤ L.base ∧ L.base < L.q := by
  have hn := h.frac
  exact ⟨Int.ediv_nonneg (Int.mul_nonneg (by have := h.mult; omega) hn.1) (by omega),
    Int.ediv_lt_of_lt_mul (by omega) (Int.mul_lt_mul_of_pos_left hn.2 h.mult)⟩

theorem point (h : Valid ids L) (i : ι) (hi : i ∈ ids) :
    0 ≤ L.term i ∧ L.term i ≤ L.branch := by
  obtain ⟨r, hp⟩ := h.uniform
  obtain ⟨j, hj, hd⟩ := List.mem_flatMap.mp (hp.mem_iff.mp (List.mem_map_of_mem hi))
  have hj' := List.mem_range.mp hj
  have hj'' := (List.mem_replicate.mp hd).2
  have hb := base_bounds h
  have he := Int.mul_le_mul_of_nonneg_left (show L.digit i ≤ (L.e : Int)-1 by omega)
    (Int.le_of_lt h.mult)
  have hz := Int.mul_nonneg (Int.le_of_lt h.mult) (show 0 ≤ L.digit i by omega)
  rw [Int.mul_sub, Int.mul_one, Int.mul_comm L.q (L.e : Int)] at he
  rw [expand h, branch]
  omega

/-- Twice the sum equals k times twice the prescribed mean. -/
theorem mean (h : Valid ids L) :
    2 * total ids L.term = (ids.length : Int) * (2*L.base + L.defect) := by
  obtain ⟨r, hp⟩ := h.uniform
  have ht : 2 * total ids L.digit = (ids.length : Int) * ((L.e : Int) - 1) := by
    rw [total, perm_sum hp, (digit_sum L.e r).1, ← hp.length_eq, List.length_map]
  rw [show L.term = (fun i => L.base + L.q * L.digit i) by funext i; exact expand h i,
    total_add, total_const, total_mul, defect]
  have he := congrArg (L.q * ·) ht
  grind
end Layer

variable {ls : List (Layer ι)} {a : Column ι}

def correction (ls : List (Layer ι)) (i : ι) : Int :=
  total ls fun L => L.term i

theorem mean_bounds (hv : ∀ L ∈ ls, Layer.Valid ids L) :
    (ids.length : Int) * total ls Layer.defect ≤ 2 * total ids (correction ls) ∧
    2 * total ids (correction ls) ≤
      2 * ((ids.length : Int) * total ls Layer.branch) -
        (ids.length : Int) * total ls Layer.defect := by
  induction ls with
  | nil =>
    rw [show correction ([] : List (Layer ι)) = fun _ => 0 by rfl, total_const]
    simp [total]
  | cons L ls ih =>
    have h := hv L (by simp)
    have hi := ih fun K hK => hv K (by simp [hK])
    have hb := Layer.base_bounds h
    have hl := Int.mul_le_mul_of_nonneg_left
      (show L.defect ≤ 2*L.base + L.defect by omega) (Int.natCast_nonneg ids.length)
    have hu := Int.mul_le_mul_of_nonneg_left
      (show 2*L.base + L.defect ≤ 2*L.branch - L.defect by
        unfold Layer.branch Layer.defect; omega) (Int.natCast_nonneg ids.length)
    rw [← Layer.mean h] at hl hu
    rw [Int.mul_sub, Int.mul_left_comm (ids.length : Int) 2] at hu
    have hc : correction (L :: ls) = fun i => L.term i + correction ls i := by
      funext i
      simp [correction, total]
    rw [hc, total_add]
    simp only [total, List.map_cons, List.sum_cons, Int.mul_add] at hi hl hu ⊢
    omega

/-- H = sum q*(e-1) is the integer m*S, and B is the total branch cost. -/
structure Data (m : Int) (ids : List ι) (a : Column ι) (ls : List (Layer ι)) : Prop where
  valid : ∀ L ∈ ls, Layer.Valid ids L
  genus : 2 * ((ids.length : Int)*m - m) ≤ (ids.length : Int) * total ls Layer.defect
  budget : total ls Layer.branch ≤ 2*m - 2
  correct : ∀ i ∈ ids, a.C i = correction ls i
  relation : ∀ i ∈ ids, a.w = m * a.z i - m + 1 + a.C i

theorem admissible (h : Data m ids a ls) :
    (ids.length : Int) ≤ m ∧ Admissible m ids a := by
  have hB := h.budget
  have hg := h.genus
  have hb := Int.mul_le_mul_of_nonneg_left hB (Int.natCast_nonneg ids.length)
  rw [Int.mul_sub, Int.mul_left_comm _ 2 m, Int.mul_comm _ 2] at hb
  obtain ⟨hl, hu⟩ := mean_bounds h.valid
  rw [← total_eq ids h.correct] at hl hu
  refine ⟨by omega, h.relation, ?_, by omega, by omega⟩
  intro i hi
  rw [h.correct i hi, correction]
  have hh := fun L hL => Layer.point (h.valid L hL) i hi
  have ho := total_mono ls (f := fun _ => 0) (g := fun L => L.term i)
    (fun L hL => (hh L hL).1)
  rw [total_const, Int.mul_zero] at ho
  exact ⟨ho, Int.le_trans (total_mono ls (fun L hL => (hh L hL).2)) hB⟩

theorem finite_fibre_from_floors (hm : 0 < m) (c : Int) (ts : List (Column ι))
    (h : ∀ a ∈ ts, ∃ ls, Data m ids a ls) :
    total ids (fun i => energy c (ts.map fun a => a.z i)) ≤
      energy ((ids.length : Int) * c) (ts.map Column.w) := by
  cases ts with
  | nil => simp [energy, best, total_const]
  | cons a ts =>
    obtain ⟨ls, ha⟩ := h a (by simp)
    apply finite_fibre_bound hm (admissible ha).1
    intro b hb
    obtain ⟨_, hd⟩ := h b hb
    exact (admissible hd).2

end SeifertRanks.Floors
