import Std

/-!
Finite binary energy for the Seifert degree bounds paper (K3 3.62).
The input is an arbitrary ordered list of integer increments.
-/
namespace SeifertRanks

/-- A true label pays the positive part, a false one the negative part. -/
def site (b : Bool) (z : Int) : Int :=
  if b then max z 0 else max (-z) 0

/-- Only the transition false → true incurs a fee. -/
def rise (c : Int) (p b : Bool) : Int :=
  if p then 0 else if b then c else 0

/-- Read the first ds.length bits of x. The sentinel p = true avoids an
initial transition fee. There is no terminal fee. -/
def price (c : Int) (p : Bool) (x : Nat → Bool) : List Int → Int
  | [] => 0
  | z :: zs => site (x 0) z + rise c p (x 0) +
      price c (x 0) (fun n => x (n + 1)) zs

/-- Optimal suffix value given the preceding bit. -/
def best (c : Int) (p : Bool) : List Int → Int
  | [] => 0
  | z :: zs =>
      min (site false z + rise c p false + best c false zs)
          (site true z + rise c p true + best c true zs)

def energy (c : Int) (ds : List Int) : Int := best c true ds

theorem best_le_price (c : Int) (p : Bool) (x : Nat → Bool) (ds : List Int) :
    best c p ds ≤ price c p x ds := by
  induction ds generalizing p x with
  | nil => simp [best, price]
  | cons z zs ih =>
    have h := ih (x 0) (fun n => x (n+1))
    rw [price, best]
    cases he : x 0 <;> rw [he] at h <;> omega

private def addBit (b : Bool) (x : Nat → Bool) : Nat → Bool
  | 0 => b
  | n + 1 => x n

theorem best_attained (c : Int) (p : Bool) (ds : List Int) :
    ∃ x : Nat → Bool, price c p x ds = best c p ds := by
  induction ds generalizing p with
  | nil => exact ⟨fun _ => false, rfl⟩
  | cons z zs ih =>
    obtain ⟨x, hx⟩ := ih false
    obtain ⟨y, hy⟩ := ih true
    rw [best]
    rcases Int.le_total (site false z + rise c p false + best c false zs)
        (site true z + rise c p true + best c true zs) with h | h
    · refine ⟨addBit false x, ?_⟩
      rw [Int.min_eq_left h, price]
      simp only [addBit, hx]
    · refine ⟨addBit true y, ?_⟩
      rw [Int.min_eq_right h, price]
      simp only [addBit, hy]

/-- The recurrence is exactly the minimum in the paper (lines 129–134). -/
theorem energy_is_minimum (c : Int) (ds : List Int) :
    (∃ x, price c true x ds = energy c ds) ∧
    (∀ x, energy c ds ≤ price c true x ds) :=
  ⟨best_attained c true ds, fun x => best_le_price c true x ds⟩

/-- Two running costs, indexed by the last bit. -/
def forward (c P Q : Int) : List Int → Int
  | [] => min P Q
  | z :: zs => forward c (min P Q + max (-z) 0)
      (min (P+c) Q + max z 0) zs

theorem forward_spec (c P Q : Int) (ds : List Int) :
    forward c P Q ds = min (P + best c false ds) (Q + best c true ds) := by
  induction ds generalizing P Q with
  | nil => simp [forward, best]
  | cons z zs ih =>
    rw [forward, ih, best, best]
    simp only [site, rise, Bool.false_eq_true, ↓reduceIte]
    omega

/-- Starting both states at zero is valid for nonnegative fees. -/
theorem forward_correct (c : Int) (hc : 0 ≤ c) (ds : List Int) :
    forward c 0 0 ds = energy c ds := by
  rw [forward_spec, energy]
  cases ds with
  | nil => simp [best]
  | cons z zs =>
    rw [best, best]
    simp only [site, rise, Bool.false_eq_true, ↓reduceIte]
    omega


/-! ## Finite fibres, manuscript lines 306–326 -/

variable {ι : Type}

/-- Sum with multiplicity. The list may also be an enumeration of a finite type. -/
def total (ids : List ι) (f : ι → Int) : Int :=
  (ids.map f).sum

theorem total_add (ids : List ι) (f g : ι → Int) :
    total ids (fun i => f i + g i) = total ids f + total ids g := by
  induction ids with
  | nil => simp [total]
  | cons i is ih =>
    simp only [total, List.map_cons, List.sum_cons] at *
    omega

theorem total_const (ids : List ι) (a : Int) :
    total ids (fun _ => a) = (ids.length : Int) * a := by
  induction ids with
  | nil => simp [total]
  | cons i is ih =>
    simp only [total, List.map_cons, List.sum_cons, List.length_cons] at *
    have h : ((is.length + 1 : Nat) : Int) = (is.length : Int) + 1 := by omega
    rw [h, Int.add_mul, Int.one_mul]
    omega

theorem total_mul (ids : List ι) (m : Int) (f : ι → Int) :
    total ids (fun i => m * f i) = m * total ids f := by
  induction ids with
  | nil => simp [total]
  | cons i is ih =>
    simp only [total, List.map_cons, List.sum_cons] at *
    rw [Int.mul_add, ih]

theorem total_mono (ids : List ι) {f g : ι → Int}
    (h : ∀ i ∈ ids, f i ≤ g i) : total ids f ≤ total ids g := by
  induction ids with
  | nil => simp [total]
  | cons i is ih =>
    have hi := h i (by simp)
    have ht := ih (fun j hj => h j (by simp [hj]))
    simp only [total, List.map_cons, List.sum_cons] at *
    omega

theorem total_eq (ids : List ι) {f g : ι → Int}
    (h : ∀ i ∈ ids, f i = g i) : total ids f = total ids g :=
  Int.le_antisymm (total_mono ids fun i hi => Int.le_of_eq (h i hi))
    (total_mono ids fun i hi => Int.le_of_eq (h i hi).symm)

/-- At a single time, w is the W-entry, z i ranges over the Z-entries,
and C i denotes the sum of floor corrections. -/
structure Column (ι : Type) where
  w : Int
  z : ι → Int
  C : ι → Int

/-- Integer form of the pointwise and mean bounds. The last two inequalities
are the bounds for the mean multiplied by the fibre size k. -/
structure Admissible (m : Int) (ids : List ι) (a : Column ι) : Prop where
  relation : ∀ i ∈ ids, a.w = m * a.z i - m + 1 + a.C i
  point : ∀ i ∈ ids, 0 ≤ a.C i ∧ a.C i ≤ 2*m - 2
  lower : (ids.length : Int)*m - m ≤ total ids a.C
  upper : total ids a.C ≤ (ids.length : Int)*m - 2*(ids.length : Int) + m

variable {m : Int} {ids : List ι} {a : Column ι}

/-- The pointwise bounds prevent cancellation between opposite signs. -/
theorem sign_control (hm : 0 < m) (h : Admissible m ids a) (i : ι) (hi : i ∈ ids) :
    (0 ≤ a.w → 0 ≤ a.z i) ∧ (a.w ≤ 0 → a.z i ≤ 0) := by
  have e := h.relation i hi
  have b := h.point i hi
  constructor
  · intro hw
    by_cases hn : a.z i ≤ -1
    · have u := Int.mul_le_mul_of_nonneg_left hn (Int.le_of_lt hm)
      rw [Int.mul_neg, Int.mul_one] at u
      omega
    · omega
  · intro hw
    by_cases hp : 1 ≤ a.z i
    · have u := Int.mul_le_mul_of_nonneg_left hp (Int.le_of_lt hm)
      rw [Int.mul_one] at u
      omega
    · omega

/-- Summing w = m z - m + 1 + C and clearing the mean denominators. -/
theorem mean_control (h : Admissible m ids a) :
    (ids.length : Int)*a.w - (m - (ids.length : Int)) ≤ m * total ids a.z ∧
    m * total ids a.z ≤ (ids.length : Int)*a.w + (m - (ids.length : Int)) := by
  have he : total ids (fun _ => a.w) =
      total ids (fun i => (m * a.z i + (1 - m)) + a.C i) := by
    apply total_eq
    intro i hi
    have e := h.relation i hi
    omega
  rw [total_const, total_add, total_add, total_mul, total_const,
      Int.mul_sub, Int.mul_one] at he
  have lo := h.lower
  have up := h.upper
  omega

/-- Remove the error m-k for nonzero integral w. -/
private theorem cancel_error {k w t : Int} (hm : 0 < m) (hk : k ≤ m)
    (hw : 1 ≤ w) (ht : m*t ≤ k*w + (m-k)) : t ≤ w := by
  have h := Int.mul_le_mul_of_nonneg_left hw (show 0 ≤ m-k by omega)
  rw [Int.mul_one, Int.sub_mul] at h
  exact Int.le_of_mul_le_mul_left (by omega : m*t ≤ m*w) hm

theorem site_bound (hm : 0 < m) (hk : (ids.length : Int) ≤ m)
    (h : Admissible m ids a) (b : Bool) :
    total ids (fun i => site b (a.z i)) ≤ site b a.w := by
  obtain ⟨lo, up⟩ := mean_control h
  cases b
  · by_cases hw : 0 ≤ a.w
    · have e : total ids (fun i => site false (a.z i)) = total ids (fun _ => 0) := by
        apply total_eq
        intro i hi
        have hi' := (sign_control hm h i hi).1 hw
        simp [site]; omega
      rw [e, total_const, Int.mul_zero]
      simp [site]; omega
    · have e : total ids (fun i => site false (a.z i)) =
          total ids (fun i => (-1) * a.z i) := by
        apply total_eq
        intro i hi
        have hi' := (sign_control hm h i hi).2 (by omega)
        simp [site]; omega
      rw [e, total_mul, Int.neg_mul, Int.one_mul]
      have u : m * (-total ids a.z) ≤ (ids.length : Int)*(-a.w) + (m-(ids.length : Int)) := by
        rw [Int.mul_neg, Int.mul_neg]
        omega
      have ht := cancel_error hm hk (show 1 ≤ -a.w by omega) u
      simp only [site, Bool.false_eq_true, ↓reduceIte]; omega
  · by_cases hw : a.w ≤ 0
    · have e : total ids (fun i => site true (a.z i)) = total ids (fun _ => 0) := by
        apply total_eq
        intro i hi
        have hi' := (sign_control hm h i hi).2 hw
        simp [site]; omega
      rw [e, total_const, Int.mul_zero]
      simp [site]; omega
    · have e : total ids (fun i => site true (a.z i)) = total ids a.z := by
        apply total_eq
        intro i hi
        have hi' := (sign_control hm h i hi).1 (by omega)
        simp [site]; omega
      rw [e]
      have ht := cancel_error hm hk (show 1 ≤ a.w by omega) up
      simp only [site, ↓reduceIte]; omega

/-- Reuse the same labels across every row of a single fibre. -/
theorem price_bound (hm : 0 < m) (hk : (ids.length : Int) ≤ m)
    (c : Int) (p : Bool) (x : Nat → Bool) (ts : List (Column ι))
    (h : ∀ a ∈ ts, Admissible m ids a) :
    total ids (fun i => price c p x (ts.map fun a => a.z i)) ≤
      price ((ids.length : Int) * c) p x (ts.map Column.w) := by
  induction ts generalizing p x with
  | nil =>
    simp only [List.map_nil, price, total_const, Int.mul_zero]
    omega
  | cons a ts ih =>
    have ht := ih (x 0) (fun n => x (n+1)) (fun d hd => h d (by simp [hd]))
    have hs := site_bound hm hk (h a (by simp)) (x 0)
    have hr : (ids.length : Int) * rise c p (x 0) =
        rise ((ids.length : Int)*c) p (x 0) := by
      cases p <;> cases x 0 <;> simp [rise]
    simp only [List.map_cons, price]
    rw [total_add, total_add, total_const, hr]
    omega

/-- The finite-window comparison of lines 306–326, with no length bound.
We quantify over the entire common window ts, not just one time.
The geometric construction of Admissible and the limit are separate claims. -/
theorem finite_fibre_bound (hm : 0 < m) (hk : (ids.length : Int) ≤ m)
    (c : Int) (ts : List (Column ι)) (h : ∀ a ∈ ts, Admissible m ids a) :
    total ids (fun i => energy c (ts.map fun a => a.z i)) ≤
      energy ((ids.length : Int) * c) (ts.map Column.w) := by
  obtain ⟨x, hx⟩ := (energy_is_minimum ((ids.length : Int)*c) (ts.map Column.w)).1
  rw [← hx]
  refine Int.le_trans ?_ (price_bound hm hk c true x ts h)
  apply total_mono
  intro i _
  exact (energy_is_minimum c (ts.map fun a => a.z i)).2 x

/-! ## Clipping and sublevel components, manuscript lines 139–149 -/

/-- The clipped level after visiting a vertex of height u. -/
def clip (c u v : Int) := min u (max (u-c) v)

/-- Total downward variation of the clipped path. u is the present
original height, v the present clipped height. -/
def descent (c u v : Int) : List Int → Int
  | [] => 0
  | z :: zs =>
      let w := clip c (u+z) v
      max (v-w) 0 + descent c (u+z) w zs

private def level (c u P Q : Int) := u - min c (max (Q-P) 0)

private theorem update (c u P Q z : Int) (hc : 0 ≤ c) :
    level c (u+z) (min P Q + max (-z) 0) (min (P+c) Q + max z 0) =
    clip c (u+z) (level c u P Q) := by
  unfold level clip
  omega

private theorem fee (c u P Q z : Int) (hc : 0 ≤ c) :
    min (min P Q + max (-z) 0) (min (P+c) Q + max z 0) =
    min P Q + max (-z) 0 - max (level c u P Q - clip c (u+z) (level c u P Q)) 0 := by
  unfold level clip
  omega

theorem clip_zero (w v : Int) : clip 0 w v = w := by unfold clip; omega

private theorem forward_descent (c u P Q : Int) (hc : 0 ≤ c) (ds : List Int) :
    forward c P Q ds =
    min P Q + descent 0 u u ds - descent c u (level c u P Q) ds := by
  induction ds generalizing u P Q with
  | nil => simp [forward, descent]
  | cons z zs ih =>
    rw [forward, ih (u+z), update c u P Q z hc, fee c u P Q z hc]
    simp only [descent, clip_zero]
    omega

theorem energy_descent (c u : Int) (hc : 0 ≤ c) (ds : List Int) :
    energy c ds = descent 0 u u ds - descent c u u ds := by
  rw [← forward_correct c hc, forward_descent c u 0 0 hc]
  rw [show level c u 0 0 = u by unfold level; omega]
  omega

/-- Scan the path from left to right. Outside the sublevel h+c we
clear the flag. Within a component we count only the first vertex
at height at most h. Thus a component not reaching h contributes zero. -/
def hits (c h : Int) (seen : Bool) : List Int → Int
  | [] => 0
  | u :: us =>
    if u ≤ h then (if seen then 0 else 1) + hits c h true us
    else if h+c < u then hits c h false us
    else hits c h seen us

/-- Heights after the increments. The starting vertex is supplied separately. -/
def tailHeights (u : Int) : List Int → List Int
  | [] => []
  | z :: zs => (u+z) :: tailHeights (u+z) zs

def cross (h v w : Int) : Int := if w ≤ h ∧ h < v then 1 else 0

theorem hits_step (c h v u : Int) (us : List Int) :
    hits c h (decide (v ≤ h)) (u :: us) =
      cross h v (clip c u v) + hits c h (decide (clip c u v ≤ h)) us := by
  rw [hits]
  unfold cross
  by_cases hu : u ≤ h
  · have le : clip c u v ≤ h := by unfold clip; omega
    by_cases hv : v ≤ h
    · simp [hu, hv, le, show ¬ h < v by omega]
    · simp [hu, hv, le, show h < v by omega]
  · by_cases hu' : h+c < u
    · have ng : ¬ clip c u v ≤ h := by unfold clip; omega
      simp [hu, hu', ng]
    · by_cases hv : v ≤ h
      · have le : clip c u v ≤ h := by unfold clip; omega
        simp [hu, hu', hv, le, show ¬ h < v by omega]
      · have ng : ¬ clip c u v ≤ h := by unfold clip; omega
        simp [hu, hu', hv, ng]

/-- The half-open integer interval [lo,lo+n). -/
def levels (lo : Int) : Nat → List Int
  | 0 => []
  | n+1 => lo :: levels (lo+1) n

theorem cross_sum (lo v w : Int) (n : Nat) :
    total (levels lo n) (fun h => cross h v w) =
      max (min v (lo+n) - max w lo) 0 := by
  induction n generalizing lo with
  | zero => simp [levels, total]; omega
  | succ n ih =>
    have ht := ih (lo+1)
    simp only [levels, total, List.map_cons, List.sum_cons] at ht ⊢
    unfold cross at *
    split <;> omega

/-- Sum above the initial vertex, already accounting for whether it
has reached h. The window [lo,lo+n] is inclusive for vertex heights. -/
theorem hits_tail (c : Int) (lo : Int) (n : Nat)
    (u v : Int) (ds : List Int)
    (hv : lo ≤ v ∧ v ≤ lo + n)
    (hs : ∀ y ∈ tailHeights u ds, lo ≤ y ∧ y ≤ lo + n) :
    total (levels lo n) (fun h => hits c h (decide (v ≤ h)) (tailHeights u ds)) =
    descent c u v ds := by
  induction ds generalizing u v with
  | nil =>
    simp only [tailHeights, hits, total_const, Int.mul_zero, descent]
  | cons z zs ih =>
    rw [tailHeights] at hs ⊢
    have hz := hs (u+z) (by simp)
    have hw : lo ≤ clip c (u+z) v ∧ clip c (u+z) v ≤ lo+n := by
      unfold clip; omega
    have hrec := ih (u+z) (clip c (u+z) v) hw (fun y hy => hs y (by simp [hy]))
    simp only [hits_step c _ v (u+z), total_add, cross_sum, hrec, descent]
    omega

def count (c h u : Int) (ds : List Int) : Int :=
  hits c h false (u :: tailHeights u ds)

theorem count_sum (c : Int) (lo : Int) (n : Nat)
    (u : Int) (ds : List Int)
    (hs : ∀ y ∈ u :: tailHeights u ds, lo ≤ y ∧ y ≤ lo + n) :
    total (levels lo n) (fun h => count c h u ds) =
    total (levels lo n) (fun h => if u ≤ h then (1:Int) else 0) + descent c u u ds := by
  have ht := hits_tail c lo n u u ds (hs u (by simp)) (fun y hy => hs y (by simp [hy]))
  rw [← ht, ← total_add]
  apply total_eq
  intro h _
  unfold count
  rw [hits]
  by_cases hh : u ≤ h <;> simp [hh]

theorem total_sub (ids : List ι) (f g : ι → Int) :
    total ids (fun i => f i - g i) = total ids f - total ids g := by
  induction ids with
  | nil => simp [total]
  | cons i is ih =>
    simp only [total, List.map_cons, List.sum_cons] at *
    omega

/-- The energy is the sum of the losses in component count between
levels h and h+c. A component at h+c counts only if it meets level ≤ h.
Any finite height window containing every vertex may be used. -/
theorem energy_component_sum (c : Int) (hc : 0 ≤ c) (lo : Int) (n : Nat)
    (u : Int) (ds : List Int)
    (hs : ∀ y ∈ u :: tailHeights u ds, lo ≤ y ∧ y ≤ lo + n) :
    energy c ds =
      total (levels lo n) (fun h => count 0 h u ds - count c h u ds) := by
  rw [energy_descent c u hc, total_sub, count_sum 0 lo n u ds hs,
      count_sum c lo n u ds hs]
  omega

end SeifertRanks
