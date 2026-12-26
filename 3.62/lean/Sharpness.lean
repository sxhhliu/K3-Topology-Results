import Barcode

/-!
Numerical sharpness in the Seifert degree bounds paper, lines 341–347 and
397–405. The calculations are over integers. In particular the comparison
of ratios uses positive denominators and cross multiplication throughout.
-/
namespace SeifertRanks.Sharpness

/-! ## A unit bar, irrespective of ties or of the remaining steps -/

private theorem best_order (c : Int) (hc : 0 ≤ c) (ds : List Int) :
    best c true ds ≤ best c false ds ∧ best c false ds ≤ c + best c true ds := by
  cases ds with
  | nil => simp [best, hc]
  | cons z zs =>
    rw [best, best]
    simp only [rise, Bool.false_eq_true, ↓reduceIte]
    omega

private theorem best_zeros (c : Int) (hc : 0 ≤ c) (n : Nat) (ds : List Int)
    (p : Bool) : best c p (List.replicate n 0 ++ ds) = best c p ds := by
  induction n generalizing p with
  | zero => simp
  | succ n ih =>
    rw [List.replicate_succ, List.cons_append, best, ih, ih]
    have := best_order c hc ds
    cases p <;> simp only [site, rise, Bool.false_eq_true, ↓reduceIte] <;> omega

private theorem skip_left (c : Int) (hc : 0 ≤ c) (left ds : List Int)
    (hl : ∀ z ∈ left, z ≤ 0) : energy c (left ++ ds) = energy c ds := by
  unfold energy
  induction left with
  | nil => rfl
  | cons z zs ih =>
    have hz := hl z (by simp)
    have := best_order c hc (zs ++ ds)
    rw [List.cons_append, best, ← ih (fun y hy => hl y (by simp [hy]))]
    simp only [site, rise, Bool.false_eq_true, ↓reduceIte]
    omega

/-- With a positive integral fee the initial excursion contributes exactly
one, even if the first negative step is less than −1. -/
theorem energy_excursion {c z : Int} (hc : 0 < c) (hz : z < 0)
    (left : List Int) (hl : ∀ y ∈ left, y ≤ 0) (n : Nat) (ds : List Int) :
    energy c (left ++ (1 :: (List.replicate n 0 ++ z :: ds))) =
      1 + energy c ds := by
  rw [skip_left c (by omega) _ _ hl]
  unfold energy
  rw [best, best_zeros c (by omega), best_zeros c (by omega), best, best]
  have := best_order c (by omega) ds
  simp only [site, rise, Bool.false_eq_true, ↓reduceIte]
  omega

private theorem energy_zero (ds : List Int) : energy 0 ds = 0 := by
  obtain ⟨bars, h, he⟩ := binary_exists 0 ds
  rw [he 0 (by decide), total_eq bars (g := fun _ => 0)
    (fun l hl => Int.min_eq_left (bar_nonnegative h l hl)), total_const, Int.mul_zero]

theorem mult_one_nonneg (bars : List Int) : 0 ≤ mult 1 bars := by
  have h := total_mono bars (f := fun _ => 0)
    (g := fun l => if l = 1 then 1 else 0) (by intros; dsimp only; split <;> omega)
  rw [total_const, Int.mul_zero] at h
  exact h

theorem mult_one_pos (bars : List Int) : 0 < mult 1 bars ↔ 1 ∈ bars := by
  induction bars with
  | nil => simp [mult, total]
  | cons l ls ih =>
    have hn := mult_one_nonneg ls
    have he : mult 1 (l :: ls) = (if l = 1 then 1 else 0) + mult 1 ls := by
      simp [mult, total]
    rw [he, List.mem_cons]
    split <;> grind

/-- The initial peak supplies a unit lifetime in every choice of barcode.
The initial height is arbitrary and a tie at the lower level is allowed. -/
theorem unit_bar {z : Int} (hz : z < 0)
    (left : List Int) (hl : ∀ y ∈ left, y ≤ 0) (n : Nat) (ds : List Int)
    (x : Int) (bars : List Int)
    (hb : Lifetimes (x :: tailHeights x
       (left ++ (1 :: (List.replicate n 0 ++ z :: ds)))) bars) :
    1 ∈ bars := by
  obtain ⟨bs, hs⟩ := lifetimes_exist (0 :: tailHeights 0 ds)
  have ht := mult_one_nonneg bs
  rw [mult_energy 0 1 (by decide) ds _ hs, show (1-1 : Int) = 0 by decide,
      energy_zero] at ht
  rw [← mult_one_pos, mult_energy x 1 (by decide) _ _ hb,
      show (1-1 : Int) = 0 by decide, energy_zero,
      energy_excursion (by decide) hz left hl n ds,
      energy_excursion (by decide) hz left hl n ds]
  omega

/-! ## Comparing truncations -/

def rank (u : Int) (bars : List Int) : Int := total bars (fun l => min u l)

theorem rank_mono {u v : Int} (huv : u ≤ v) (bars : List Int) :
    rank u bars ≤ rank v bars :=
  total_mono bars (by intros; omega)

private theorem one_bar_bound {u N l : Int} (hu : 0 < u) (hN : u ≤ N) (hl : 0 ≤ l) :
    u * min N l + (N-u) * (if l = 1 then 1 else 0) ≤ N * min u l := by
  by_cases h : l = 1
  · rw [if_pos h, h, Int.min_eq_right (show 1 ≤ u by omega),
        Int.min_eq_right (show 1 ≤ N by omega)]
    simp only [Int.mul_one]
    omega
  rw [if_neg h, Int.mul_zero, Int.add_zero]
  by_cases hlu : l ≤ u
  · rw [Int.min_eq_right hlu, Int.min_eq_right (show l ≤ N by omega)]
    exact Int.mul_le_mul_of_nonneg_right hN hl
  rw [Int.min_eq_left (show u ≤ l by omega), Int.mul_comm N u]
  exact Int.mul_le_mul_of_nonneg_left (show min N l ≤ N by omega) (by omega)

/-- Strengthen the strict inequality by counting *all* unit bars. -/
theorem truncation_with_multiplicity {u N : Int} (hu : 0 < u) (hN : u ≤ N)
    (bars : List Int) (hn : ∀ l ∈ bars, 0 ≤ l) :
    u * rank N bars + (N-u) * mult 1 bars ≤ N * rank u bars := by
  have h := total_mono bars (fun l hl => one_bar_bound hu hN (hn l hl))
  rw [total_add, total_mul, total_mul, total_mul] at h
  exact h

/-- Line 346 with N = D c and z = K_c(Z). -/
theorem strict_truncation {u N z : Int} (hu : 0 < u) (hN : u < N)
    (bars : List Int) (hn : ∀ l ∈ bars, 0 ≤ l) (hb : 1 ∈ bars)
    (hz : z ≤ rank N bars) : u * z + N - u ≤ N * rank u bars := by
  have h := truncation_with_multiplicity hu (Int.le_of_lt hN) bars hn
  have h1 := (mult_one_pos bars).mpr hb
  have h2 := Int.mul_le_mul_of_nonneg_left (show 1 ≤ mult 1 bars by omega)
    (show 0 ≤ N-u by omega)
  rw [Int.mul_one] at h2
  have h3 := Int.mul_le_mul_of_nonneg_left hz (Int.le_of_lt hu)
  omega

/-- Direct finite energy version, without a barcode hypothesis. -/
theorem strict_excursion {u N z w : Int} (hu : 0 < u) (hN : u < N) (hz : z < 0)
    (left : List Int) (hl : ∀ y ∈ left, y ≤ 0) (n : Nat) (ds : List Int)
    (hw : w ≤ energy N (left ++ (1 :: (List.replicate n 0 ++ z :: ds)))) :
    u * w + N - u ≤ N * energy u (left ++ (1 :: (List.replicate n 0 ++ z :: ds))) := by
  obtain ⟨bs, hs, he⟩ := binary_exists 0 (left ++ (1 :: (List.replicate n 0 ++ z :: ds)))
  rw [he N (by omega)] at hw
  rw [he u (by omega)]
  exact strict_truncation hu hN bs (bar_nonnegative hs) (unit_bar hz left hl n ds 0 bs hs) hw

/-! ## Why the zero row has the required excursion

We work with any finite list of arms of positive denominator. A row with
a positive-energy window forces a unit bar on the zero row. This only
uses the floor formula for the entries and the binary optimization.
-/

structure RowData (ι : Type) where
  ids : List ι
  e0 : Int
  ω : ι → Int
  α : ι → Int
  pos : ∀ i ∈ ids, 0 < α i

namespace RowData
variable {ι : Type} (A : RowData ι)

def row (b0 : Int) (b : ι → Int) (t : Int) : Int :=
  1 + b0 - t*A.e0 + total A.ids (fun i => (b i - t*A.ω i) / A.α i)

def zeroRow : Int → Int := A.row 0 (fun _ => 0)

theorem zero_at_origin : A.zeroRow 0 = 1 := by
  simp only [zeroRow, row, Int.zero_mul, Int.sub_zero, Int.zero_ediv, total_const,
    Int.mul_zero]
  omega

private theorem floor_superadd (a b d : Int) (hd : 0 < d) :
    a/d + b/d ≤ (a+b)/d := by
  rw [Int.le_ediv_iff_mul_le hd, Int.add_mul]
  exact Int.add_le_add (Int.ediv_mul_le _ (by omega)) (Int.ediv_mul_le _ (by omega))

/-- The largest possible drop over a fixed separation occurs at zero
residues. No restriction on the centre or even on the residues is needed. -/
theorem maximal_drop (b0 : Int) (b : ι → Int) (t l : Int) :
    A.row b0 b t - A.row b0 b (t+l) ≤ 1 - A.zeroRow l := by
  have h := total_mono A.ids
    (f := fun i => (b i - t*A.ω i) / A.α i + (0 - l*A.ω i) / A.α i)
    (g := fun i => (b i - (t+l)*A.ω i) / A.α i) (by
      intro i hi
      dsimp only
      rw [show b i - (t+l)*A.ω i = b i - t*A.ω i + (0 - l*A.ω i) by grind]
      exact floor_superadd _ _ _ (A.pos i hi))
  rw [total_add] at h
  simp only [zeroRow, row]
  rw [Int.add_mul t l]
  omega

theorem negative_of_pair {b0 t l : Int} {b : ι → Int}
    (hp : 0 < A.row b0 b t) (hn : A.row b0 b (t+l) < 0) :
    A.zeroRow l < 0 := by
  have := A.maximal_drop b0 b t l
  omega

/-- Clear a positive common denominator s in the Euler-number inequality.
Then the zero row has no positive step before the origin. -/
theorem nonpositive_left {s : Int} (hs : 0 < s) (w : ι → Int)
    (hw : ∀ i ∈ A.ids, s * A.ω i = w i * A.α i)
    (he : s * A.e0 + total A.ids w < 0) {t : Int} (ht : t < 0) :
    A.zeroRow t ≤ 0 := by
  have h := total_mono A.ids
    (f := fun i => s * ((0 - t*A.ω i) / A.α i))
    (g := fun i => (-t)*w i) (by
      intro i hi
      have hi' := A.pos i hi
      have hle := Int.mul_le_mul_of_nonneg_left
        (Int.ediv_mul_le (0 - t*A.ω i) (show A.α i ≠ 0 by omega)) (Int.le_of_lt hs)
      dsimp only
      apply Int.le_of_mul_le_mul_right _ hi'
      rw [Int.mul_assoc, Int.mul_assoc, ← hw i hi]
      exact Int.le_trans hle (Int.le_of_eq (by grind)))
  rw [total_mul, total_mul] at h
  have hneg := Int.mul_lt_mul_of_pos_left he (show 0 < -t by omega)
  rw [Int.mul_zero, Int.mul_add] at hneg
  have heq : s * (A.zeroRow t - 1) =
      (-t)*(s*A.e0) + s*total A.ids (fun i => (0 - t*A.ω i) / A.α i) := by
    unfold zeroRow row
    grind
  have hslt : s * (A.zeroRow t - 1) < s*0 := by rw [Int.mul_zero]; omega
  have := Int.lt_of_mul_lt_mul_left hslt (Int.le_of_lt hs)
  omega

private theorem mem_levels {s t : Int} {n : Nat} (h : t ∈ levels s n) :
    s ≤ t ∧ t < s+n := by
  induction n generalizing s with
  | zero => simp [levels] at h
  | succ n ih =>
    rw [levels, List.mem_cons] at h
    rcases h with he | ht
    · omega
    · have := ih ht
      omega

private theorem no_negative {c : Int} (ds : List Int) (h : ∀ z ∈ ds, 0 ≤ z) :
    best c false ds ≤ 0 := by
  induction ds with
  | nil => simp [best]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun z hz => h z (by simp [hz]))
    rw [best]
    simp only [site, rise, Bool.false_eq_true, ↓reduceIte]
    omega

/-- A positive cost gives an actual positive-to-negative pair within
the window, with a positive separation shorter than its length. -/
theorem negative_of_energy {c b0 : Int} {b : ι → Int} (hc : 0 ≤ c)
    (s : Int) (n : Nat) (h : 0 < energy c ((levels s n).map (A.row b0 b))) :
    ∃ l : Int, 0 < l ∧ l < n ∧ A.zeroRow l < 0 := by
  induction n generalizing s with
  | zero => simp [levels, energy, best] at h
  | succ n ih =>
    rw [levels, List.map_cons] at h
    by_cases hp : 0 < A.row b0 b s
    · let tail := (levels (s+1) n).map (A.row b0 b)
      have hex : ∃ z ∈ tail, z < 0 := by
        apply Classical.byContradiction
        intro hn
        have ht := no_negative (c := c) tail (by
          intro z hz
          exact Int.le_of_not_gt (fun hneg => hn ⟨z,hz,hneg⟩))
        change 0 < best c true (A.row b0 b s :: tail) at h
        rw [best] at h
        simp only [site, rise, Bool.false_eq_true, ↓reduceIte] at h
        omega
      obtain ⟨z,hz,hneg⟩ := hex
      obtain ⟨t,ht,rfl⟩ := List.mem_map.mp hz
      have := mem_levels ht
      exact ⟨t-s, by omega, by omega, A.negative_of_pair hp (by
        rw [show s+(t-s) = t by omega]; exact hneg)⟩
    · have he := skip_left c hc [A.row b0 b s] ((levels (s+1) n).map (A.row b0 b))
        (by simp; omega)
      rw [List.singleton_append] at he
      rw [he] at h
      obtain ⟨l,hp',hl,hn⟩ := ih (s+1) h
      exact ⟨l,hp',by omega,hn⟩

private theorem first_negative (d : Int → Int) (n : Nat)
    (h : ∃ l : Int, 0 ≤ l ∧ l < n ∧ d l < 0) :
    ∃ k : Nat, k < n ∧ d k < 0 ∧ ∀ i : Int, 0 ≤ i → i < k → 0 ≤ d i := by
  induction n with
  | zero => obtain ⟨l,hl,hl',_⟩ := h; omega
  | succ n ih =>
    by_cases hh : ∃ l : Int, 0 ≤ l ∧ l < n ∧ d l < 0
    · obtain ⟨k,hk,hn,hmin⟩ := ih hh
      exact ⟨k,by omega,hn,hmin⟩
    · obtain ⟨l,hl,hl',hn⟩ := h
      have he : l = n := by
        by_cases he' : l < n
        · exact False.elim (hh ⟨l,hl,he',hn⟩)
        omega
      rw [he] at hn
      exact ⟨n,by omega,hn,fun i hi hi' =>
        Int.le_of_not_gt (fun hneg => hh ⟨i,hi,hi',hneg⟩)⟩

private theorem zeros_then_negative (d : Int → Int) (s : Int) (k n : Nat) (hk : k < n)
    (hz : ∀ t : Int, s ≤ t → t < s+k → d t = 0) :
    ∃ ds, (levels s n).map d = List.replicate k 0 ++ d (s+k) :: ds := by
  induction k generalizing s n with
  | zero =>
    cases n with
    | zero => omega
    | succ n => simp [levels]
  | succ k ih =>
    cases n with
    | zero => omega
    | succ n =>
      obtain ⟨ds,he⟩ := ih (s+1) n (by omega) (by
        intro t ht ht'; exact hz t (by omega) (by omega))
      refine ⟨ds, ?_⟩
      rw [levels, List.map_cons, hz s (by omega) (by omega), he, List.replicate_succ,
        List.cons_append, show s+1+(k : Int) = s+((k+1 : Nat) : Int) by omega]

/-- A positive-energy window in *any* row yields the stated excursion
in every sufficiently long zero-row prefix, here of length at least n. -/
theorem zero_excursion {c b0 : Int} {b : ι → Int} (hc : 0 ≤ c)
    (s : Int) (n m : Nat) (hm : n ≤ m)
    (h : 0 < energy c ((levels s n).map (A.row b0 b))) :
    ∃ (k : Nat) (z : Int) (ds : List Int), z < 0 ∧
      (levels 0 m).map A.zeroRow = 1 :: (List.replicate k 0 ++ z :: ds) := by
  obtain ⟨l,hl,hl',hn⟩ := A.negative_of_energy hc s n h
  obtain ⟨k,hk,hneg,hmin⟩ := first_negative A.zeroRow n ⟨l,by omega,hl',hn⟩
  cases k with
  | zero => simp [A.zero_at_origin] at hneg
  | succ k =>
    have hz : ∀ t : Int, 1 ≤ t → t < 1+(k : Int) → A.zeroRow t = 0 := by
      intro t ht ht'
      have h0 := hmin t (by omega) (by omega)
      by_cases hp : 0 < A.zeroRow t
      · have h1 := A.negative_of_pair (l := ((k+1 : Nat) : Int)-t) hp (by
          rw [show t + (((k+1 : Nat) : Int)-t) = ((k+1 : Nat) : Int) by omega]
          exact hneg)
        have h2 := hmin (((k+1 : Nat) : Int)-t) (by omega) (by omega)
        omega
      omega
    cases m with
    | zero => omega
    | succ m =>
      obtain ⟨ds,he⟩ := zeros_then_negative A.zeroRow 1 k m (by omega) hz
      refine ⟨k,_,ds,hneg,?_⟩
      rw [levels, List.map_cons, A.zero_at_origin, Int.zero_add, he,
        show 1+(k : Int) = ((k+1 : Nat) : Int) by omega]

/-- The unit-bar implication of line 342 in the finite row model. -/
theorem unit_bar_of_energy {c b0 : Int} {b : ι → Int} (hc : 0 ≤ c)
    (s : Int) (n m : Nat) (hm : n ≤ m)
    (h : 0 < energy c ((levels s n).map (A.row b0 b)))
    (x : Int) (bars : List Int)
    (hb : Lifetimes (x :: tailHeights x ((levels 0 m).map A.zeroRow)) bars) :
    1 ∈ bars := by
  obtain ⟨k,z,ds,hz,he⟩ := A.zero_excursion hc s n m hm h
  rw [he] at hb
  exact unit_bar hz [] (by simp) k ds x bars hb

end RowData

/-! ## Passing to a finite list of rows

All windows have the same positive-time length m. The zero row is
displayed separately, and the other rows need not be distinct.
-/

namespace RowData
variable {ι : Type} (A : RowData ι)

def source (m : Nat) (rows : List (Int × (ι → Int))) (c : Int) : Int :=
  energy c ((levels 0 m).map A.zeroRow) +
    total rows (fun b => energy c ((levels 0 m).map (A.row b.1 b.2)))

private theorem rank_append (u : Int) (bs cs : List Int) :
    rank u (bs ++ cs) = rank u bs + rank u cs := by
  unfold rank total
  induction bs <;> simp_all [Int.add_assoc]

private theorem other_bars (m : Nat) (rows : List (Int × (ι → Int))) :
    ∃ bs : List Int, (∀ l ∈ bs, 0 ≤ l) ∧ ∀ u : Int, 0 ≤ u →
      total rows (fun b => energy u ((levels 0 m).map (A.row b.1 b.2))) = rank u bs := by
  induction rows with
  | nil => exact ⟨[],by simp,fun _ _ => rfl⟩
  | cons b rows ih =>
    obtain ⟨cs,hc,he⟩ := ih
    obtain ⟨bs,hb,hu⟩ := binary_exists 0 ((levels 0 m).map (A.row b.1 b.2))
    refine ⟨bs ++ cs, ?_, ?_⟩
    · intro l hl
      rcases List.mem_append.mp hl with h | h
      · exact bar_nonnegative hb l h
      · exact hc l h
    · intro u h
      rw [rank_append, ← he u h]
      simp [total, hu u h, rank]

/-- One aggregate barcode works simultaneously for every order. A single
positive source value forces the unit bar, even if the positive summand
is initially known only on a different row. -/
theorem source_bars {m : Nat} {rows : List (Int × (ι → Int))} {N : Int}
    (hN : 0 ≤ N) (h : 0 < A.source m rows N) :
    ∃ bs : List Int, (∀ l ∈ bs, 0 ≤ l) ∧ 1 ∈ bs ∧
      ∀ u : Int, 0 ≤ u → A.source m rows u = rank u bs := by
  have hex : ∃ (b0 : Int) (b : ι → Int), 0 < energy N ((levels 0 m).map (A.row b0 b)) := by
    apply Classical.byContradiction
    intro hn
    have hle : ∀ (b0 : Int) (b : ι → Int),
        energy N ((levels 0 m).map (A.row b0 b)) ≤ 0 :=
      fun b0 b => Int.le_of_not_gt (fun hp => hn ⟨b0,b,hp⟩)
    have ht := total_mono rows
      (f := fun b => energy N ((levels 0 m).map (A.row b.1 b.2)))
      (g := fun _ => 0) (fun b _ => hle b.1 b.2)
    rw [total_const, Int.mul_zero] at ht
    have hz : energy N ((levels 0 m).map A.zeroRow) ≤ 0 := hle 0 (fun _ => 0)
    unfold source at h
    omega
  obtain ⟨b0,b,hpos⟩ := hex
  obtain ⟨bs,hb,he⟩ := binary_exists 0 ((levels 0 m).map A.zeroRow)
  obtain ⟨cs,hc,hf⟩ := A.other_bars m rows
  refine ⟨bs ++ cs, ?_, List.mem_append.mpr (.inl ?_), ?_⟩
  · intro l hl
    rcases List.mem_append.mp hl with hh | hh
    · exact bar_nonnegative hb l hh
    · exact hc l hh
  · exact A.unit_bar_of_energy hN 0 m m (by omega) hpos 0 bs hb
  · intro u hu
    rw [source, rank_append, he u hu, hf u hu]
    rfl

/-- The strict inequality for the full finite sum of floor-row energies.
Only the numerical comparison at N is needed in addition to positivity. -/
theorem strict_source {m : Nat} {rows : List (Int × (ι → Int))} {u N z : Int}
    (hu : 0 < u) (hN : u < N) (hz : 0 < z) (hle : z ≤ A.source m rows N) :
    u*z + N - u ≤ N * A.source m rows u := by
  obtain ⟨bs,hn,hb,he⟩ := A.source_bars (m := m) (rows := rows) (N := N) (by omega)
    (Int.lt_of_lt_of_le hz hle)
  rw [he N (by omega)] at hle
  rw [he u (by omega)]
  exact strict_truncation hu hN bs hn hb hle

end RowData

/-! ## Explicit approximations by the integral-source formula

Take p = D+1. Then F = p q - p - q = M D p D - 1. The target value
in the formula is the source value at N = D c. No existence assertion
about manifolds or their Floer groups is built into these definitions.
-/

def frobenius (D M : Int) : Int := M * D * (D+1) * D - 1

theorem frobenius_eq (D M : Int) :
    let p := D+1
    let q := M*D*p+1
    frobenius D M = p*q-p-q := by
  unfold frobenius
  grind

theorem coprime_choice (D : Nat) : Nat.Coprime (D+1) D := by
  unfold Nat.Coprime
  rw [Nat.gcd_comm, Nat.add_comm, Nat.gcd_add_self_right, Nat.gcd_one_right]

def familyRank (D M t : Int) : Int := D*t*(frobenius D M - (D+1)*(t-1))

theorem family_gap (D M u N : Int) :
    N * familyRank D M u - u * familyRank D M N = D*N*(u*(D+1)*(N-u)) := by
  unfold familyRank
  grind

private theorem le_mul {m d : Int} (hm : 0 ≤ m) (hd : 0 < d) : m ≤ m*d := by
  have := Int.mul_le_mul_of_nonneg_left (show 1 ≤ d by omega) hm
  rwa [Int.mul_one] at this

/-- A threshold for the approximation. The error in the cross product
is less than 1/r times the denominator, uniformly for all larger M. -/
def cutoff (D c u N r : Int) : Int :=
  max (2*c) (r*(u*(D+1)*(N-u)) + (D+1)*(N-1) + 2)

theorem family_approx {D c u N r M : Int}
    (hD : 0 < D) (hc : 0 < c) (hu : 0 < u) (hN : u ≤ N)
    (hr : 0 < r) (hM : cutoff D c u N r ≤ M) :
    2*c ≤ M ∧ 0 < familyRank D M N ∧
    0 ≤ N * familyRank D M u - u * familyRank D M N ∧
    r * (N * familyRank D M u - u * familyRank D M N) < familyRank D M N := by
  unfold cutoff at hM
  have hDN := Int.mul_pos hD (show 0 < N by omega)
  have hgap := Int.mul_nonneg
    (Int.le_of_lt (Int.mul_pos hu (show 0 < D+1 by omega))) (show 0 ≤ N-u by omega)
  have hF : M ≤ frobenius D M + 1 := by
    have h1 := le_mul (show 0 ≤ M by omega) hD
    have h2 := le_mul (show 0 ≤ M*D by omega) (show 0 < D+1 by omega)
    have h3 := le_mul (show 0 ≤ M*D*(D+1) by omega) hD
    unfold frobenius
    omega
  have hsmall : r*(u*(D+1)*(N-u)) < frobenius D M - (D+1)*(N-1) := by omega
  have hpos := Int.mul_nonneg (Int.le_of_lt hr) hgap
  rw [family_gap]
  refine ⟨by omega, Int.mul_pos hDN (by omega : 0 < frobenius D M - (D+1)*(N-1)),
    Int.mul_nonneg (Int.le_of_lt hDN) hgap, ?_⟩
  rw [← Int.mul_assoc, Int.mul_comm r (D*N), Int.mul_assoc]
  exact Int.mul_lt_mul_of_pos_left hsmall hDN

/-! ## Sharpness for an arbitrary class of numerical pairs

R y z means that the source and target ranks are y and z. The three
inputs below separate the comparison and the two geometric constructions.
No condition is imposed on the examples above threshold when u ≤ D c,
or on the integral-source family when u > D c.
-/

/-- Numerical inputs from the main theorem and the unit-bar lemma. -/
def Compared (R : Int → Int → Prop) (N u : Int) : Prop :=
  ∀ y z, R y z → 0 < z ∧ ∃ bars : List Int,
    (∀ l ∈ bars, 0 ≤ l) ∧ 1 ∈ bars ∧ y = rank u bars ∧ z ≤ rank N bars

/-- The infimum in cross-multiplied form. The second condition uses
all positive integer precisions r. -/
def RatioInfimum (R : Int → Int → Prop) (a b : Int) : Prop :=
  0 < b ∧ (∀ y z, R y z → 0 < z ∧ a*z ≤ b*y) ∧
  ∀ r : Int, 0 < r → ∃ y z, R y z ∧ r*(b*y-a*z) < z

/-- Test every proposed rational lower bound i/j.
This direction also gives the sharp universal truncation threshold. -/
theorem RatioInfimum.lower_bounds {R : Int → Int → Prop} {a b : Int}
    (h : RatioInfimum R a b) (i j : Int) (hj : 0 < j) :
    (∀ y z, R y z → i*z ≤ j*y) ↔ i*b ≤ j*a := by
  obtain ⟨hb, hlo, hex⟩ := h
  constructor
  · intro hi
    obtain ⟨y,z,hR,hclose⟩ := hex j hj
    have hz := (hlo y z hR).1
    have hm := Int.mul_le_mul_of_nonneg_right (hi y z hR) (Int.le_of_lt hb)
    have he : (i*b - j*a) * z = i*z*b - j*a*z := by grind
    have hf : j*(b*y-a*z) = j*y*b - j*a*z := by grind
    by_cases hbad : i*b ≤ j*a
    · exact hbad
    have hgap := Int.mul_le_mul_of_nonneg_right (show 1 ≤ i*b - j*a by omega)
      (Int.le_of_lt hz)
    rw [Int.one_mul] at hgap
    omega
  · intro hi y z hR
    obtain ⟨hz, hlow⟩ := hlo y z hR
    have h1 := Int.mul_le_mul_of_nonneg_right hi (Int.le_of_lt hz)
    have h2 := Int.mul_le_mul_of_nonneg_left hlow (Int.le_of_lt hj)
    apply Int.le_of_mul_le_mul_left _ hb
    calc
      b*(i*z) = (i*b)*z := by grind
      _ ≤ (j*a)*z := h1
      _ = j*(a*z) := Int.mul_assoc _ _ _
      _ ≤ j*(b*y) := h2
      _ = b*(j*y) := by grind

/-- The numerical conclusion of Theorem 1.2, including non-attainment
below the threshold. At equality only the integral-source family is used. -/
theorem ratio_infimum {D c u : Int} (hD : 0 < D) (hc : 0 < c) (hu : 0 < u)
    {R : Int → Int → Prop} (h : Compared R (D*c) u)
    (family : u ≤ D*c → ∀ M, 2*c ≤ M → R (familyRank D M u) (familyRank D M (D*c)))
    (single : D*c < u → R 1 1) :
    RatioInfimum R (min u (D*c)) (D*c) ∧
    ((∃ y z, R y z ∧ D*c*y = min u (D*c)*z) ↔ D*c ≤ u) := by
  have hN := Int.mul_pos hD hc
  have strict : u < D*c → ∀ y z, R y z → u*z + D*c - u ≤ D*c*y := by
    intro hs y z hR
    obtain ⟨_, bars, hn, hb, rfl, hz⟩ := h y z hR
    exact strict_truncation hu hs bars hn hb hz
  have approx : ∀ r : Int, 0 < r → ∃ y z, R y z ∧ r*(D*c*y-min u (D*c)*z) < z := by
    intro r hr
    rcases Int.lt_or_le (D*c) u with hs | hs
    · refine ⟨1, 1, single hs, ?_⟩
      rw [Int.min_eq_right (Int.le_of_lt hs)]
      simp
    · let M := cutoff D c u (D*c) r
      have ha := family_approx hD hc hu hs hr (Int.le_refl M)
      rw [Int.min_eq_left hs]
      exact ⟨_, _, family hs M ha.1, ha.2.2.2⟩
  constructor
  · refine ⟨hN, ?_, approx⟩
    intro y z hR
    obtain ⟨hz, bars, _, _, he, hbound⟩ := h y z hR
    refine ⟨hz, ?_⟩
    rcases Int.lt_or_le u (D*c) with hs | hs
    · rw [Int.min_eq_left (Int.le_of_lt hs)]
      have := strict hs y z hR
      omega
    · rw [Int.min_eq_right hs, he]
      exact Int.mul_le_mul_of_nonneg_left
        (Int.le_trans hbound (rank_mono hs bars)) (Int.le_of_lt hN)
  · constructor
    · rintro ⟨y,z,hR,he⟩
      rcases Int.lt_or_le u (D*c) with hs | hs
      · rw [Int.min_eq_left (Int.le_of_lt hs)] at he
        have := strict hs y z hR
        omega
      · exact hs
    · intro hs
      rw [Int.min_eq_right hs]
      rcases Int.lt_or_eq_of_le hs with hs' | hs'
      · exact ⟨1,1,single hs',rfl⟩
      · have hf := family (by omega) (2*c) (Int.le_refl _)
        exact ⟨_,_,hf,by rw [hs']⟩

theorem least_order {R : Int → Int → Prop} {N u : Int}
    (h : RatioInfimum R (min u N) N) :
    (∀ y z, R y z → z ≤ y) ↔ N ≤ u := by
  have := h.lower_bounds 1 1 (by decide)
  simp only [Int.one_mul] at this
  exact this.trans (by omega)

/-! ## Unconditional result for the explicit numerical family -/

def familyPairs (D c u y z : Int) : Prop :=
  ∃ M : Int, 2*c ≤ M ∧ y = familyRank D M u ∧ z = familyRank D M (D*c)

theorem family_denominator {D c M : Int} (hD : 0 < D) (hc : 0 < c) (hM : 2*c ≤ M) :
    0 < familyRank D M (D*c) := by
  have hN := Int.mul_pos hD hc
  have h1 := Int.mul_le_mul_of_nonneg_right hM (Int.le_of_lt hD)
  have h2 := Int.mul_le_mul_of_nonneg_right h1 (show 0 ≤ D+1 by omega)
  have h3 := le_mul (Int.le_of_lt
    (Int.mul_pos (Int.mul_pos (show 0 < M by omega) hD) (show 0 < D+1 by omega))) hD
  have h4 := Int.mul_pos hN (show 0 < D+1 by omega)
  have h5 : 2*c*D*(D+1) = 2*((D*c)*(D+1)) := by grind
  have h6 : (D+1)*(D*c-1) = (D*c)*(D+1) - (D+1) := by grind
  unfold familyRank frobenius
  exact Int.mul_pos (Int.mul_pos hD hN) (by omega)

/-- For all admissible parameters the *formulas themselves* give ratios
with this infimum and this exact attainment criterion. There is no
assumption about a class of maps, about a barcode, or about comparisons. -/
theorem family_infimum {D c u : Int} (hD : 0 < D) (hc : 0 < c) (hu : 0 < u)
    (hle : u ≤ D*c) :
    RatioInfimum (familyPairs D c u) u (D*c) ∧
    (∀ M : Int, 2*c ≤ M →
      (D*c*familyRank D M u = u*familyRank D M (D*c) ↔ u = D*c)) := by
  have hN := Int.mul_pos hD hc
  have hDN := Int.mul_pos hD hN
  have hp := Int.mul_pos hu (show 0 < D+1 by omega)
  constructor
  · refine ⟨hN, ?_, ?_⟩
    · rintro _ _ ⟨M,hM,rfl,rfl⟩
      refine ⟨family_denominator hD hc hM, ?_⟩
      have hgap := family_gap D M u (D*c)
      have hn := Int.mul_nonneg (Int.le_of_lt hDN)
        (Int.mul_nonneg (Int.le_of_lt hp) (show 0 ≤ D*c-u by omega))
      omega
    · intro r hr
      let M := cutoff D c u (D*c) r
      have ha := family_approx hD hc hu hle hr (Int.le_refl M)
      exact ⟨_,_,⟨M,ha.1,rfl,rfl⟩,ha.2.2.2⟩
  · intro M _
    constructor
    · intro he
      rcases Int.lt_or_eq_of_le hle with hlt | heq
      · have hgap := family_gap D M u (D*c)
        have hp' := Int.mul_pos hDN (Int.mul_pos hp (show 0 < D*c-u by omega))
        omega
      · exact heq
    · intro he
      rw [he]

/-- Concrete witnesses for every failure of the smaller universal order.
The bound on M is effective. -/
theorem family_below_target {D c u M : Int} (hD : 0 < D) (hc : 0 < c) (hu : 0 < u)
    (hlt : u < D*c) (hM : cutoff D c u (D*c) 1 ≤ M) :
    2*c ≤ M ∧ 0 < familyRank D M (D*c) ∧ familyRank D M u < familyRank D M (D*c) := by
  obtain ⟨hM',hz,_,he⟩ := family_approx hD hc hu (Int.le_of_lt hlt) (by decide) hM
  rw [Int.one_mul] at he
  have hmul := Int.mul_le_mul_of_nonneg_right (show u+1 ≤ D*c by omega) (Int.le_of_lt hz)
  rw [Int.add_mul, Int.one_mul] at hmul
  refine ⟨hM',hz,Int.lt_of_mul_lt_mul_left (a := D*c) ?_ (by omega)⟩
  omega

/-! ## The single-pair example above the threshold, line 404 -/

/-- The row based at a proposed first time, with centre v and residues
x,y,z. The two integral terms have been absorbed into the last two floors. -/
def singleRow (s v x y z t : Int) : Int :=
  1 + v + (x-t)/(s-1) + (y+t)/(s+1) + (z+t)/(s+1)

theorem singleRow_eq (s v x y z t : Int) (hs : 4 ≤ s) :
    singleRow s v x y z t =
      1 + v + 2*t + (x-t)/(s-1) + (y-t*s)/(s+1) + (z-t*s)/(s+1) := by
  have step (r : Int) : (r-t*s)/(s+1) = (r+t)/(s+1) - t := by
    rw [show r-t*s = (r+t) + (-t)*(s+1) by grind,
        Int.add_ediv_of_dvd_right (by exact ⟨-t, Int.mul_comm _ _⟩),
        Int.mul_ediv_cancel _ (by omega)]
    omega
  rw [step y, step z]
  unfold singleRow
  omega

/-- All separations, including those larger than s, are handled directly
with integer division. The result classifies pairs based at time zero. -/
theorem single_pair {s v x y z l : Int} (hs : 4 ≤ s) (hl : 0 < l)
    (hx : 0 ≤ x ∧ x < s-1) (hy : 0 ≤ y ∧ y < s+1) (hz : 0 ≤ z ∧ z < s+1) :
    (0 < singleRow s v x y z 0 ∧ singleRow s v x y z l < 0) ↔
    l = s ∧ v = 0 ∧ x = 0 ∧ y = 0 ∧ z = 0 := by
  have ha : 0 < s-1 := by omega
  have hb : 0 < s+1 := by omega
  have h0 : singleRow s v x y z 0 = 1 + v := by
    simp [singleRow, Int.ediv_eq_zero_of_lt hx.1 hx.2,
      Int.ediv_eq_zero_of_lt hy.1 hy.2, Int.ediv_eq_zero_of_lt hz.1 hz.2]
  have hfirst : (0-s)/(s-1) = -2 := by
    apply Int.le_antisymm
    · rw [Int.ediv_le_iff_le_mul ha]; omega
    · rw [Int.le_ediv_iff_mul_le ha]; omega
  rw [h0]
  constructor
  · rintro ⟨hp, hn⟩
    unfold singleRow at hn
    let q := l/(s+1)
    have hqy : q ≤ (y+l)/(s+1) := Int.ediv_le_ediv hb (by omega)
    have hqz : q ≤ (z+l)/(s+1) := Int.ediv_le_ediv hb (by omega)
    have hsmall : l < s+1 := by
      by_cases hle : s+1 ≤ l
      · have hq : 1 ≤ q := (Int.le_ediv_iff_mul_le hb).mpr (by omega)
        have hupper : l < q*(s+1)+(s+1) :=
          (Int.ediv_le_iff_le_mul hb).mp (Int.le_refl q)
        have hprod := Int.mul_le_mul_of_nonneg_right (show 1 ≤ s-3 by omega)
          (show 0 ≤ q by omega)
        have hxq : -(2*q+1) ≤ (x-l)/(s-1) := by
          rw [Int.le_ediv_iff_mul_le ha]
          have he : -(2*q+1)*(s-1) = -(q*(s+1)+(s+1)) + 2 - (s-3)*q := by grind
          rw [Int.one_mul] at hprod
          omega
        omega
      omega
    have hq : q = 0 := Int.ediv_eq_zero_of_lt (by omega) hsmall
    have hxa : (x-l)/(s-1) ≤ -2 := by omega
    rw [Int.ediv_le_iff_le_mul ha] at hxa
    have hel : l = s := by omega
    have hex : x = 0 := by omega
    subst l
    subst x
    rw [hfirst] at hn
    have hy' : (y+s)/(s+1) ≤ 0 := by omega
    have hz' : (z+s)/(s+1) ≤ 0 := by omega
    rw [Int.ediv_le_iff_le_mul hb, Int.zero_mul] at hy' hz'
    omega
  · rintro ⟨hel,rfl,rfl,rfl,rfl⟩
    subst l
    unfold singleRow
    rw [hfirst, Int.zero_add, Int.ediv_eq_zero_of_lt (by omega : 0 ≤ s) (by omega : s < s+1)]
    omega

end SeifertRanks.Sharpness
