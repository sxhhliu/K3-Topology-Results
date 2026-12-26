import Barcode

/-! Finite-orbit version of Lemma 2.2. -/
namespace SeifertRanks.Windows

variable {c : Int}

theorem best_nonneg (hc : 0 ≤ c) (p : Bool) (ds : List Int) : 0 ≤ best c p ds := by
  induction ds generalizing p with
  | nil => simp [best]
  | cons z zs ih =>
    have h := ih true
    have k := ih false
    rw [best]
    cases p <;> simp only [rise, site, Bool.false_eq_true, ↓reduceIte] <;> omega

theorem best_true_le (hc : 0 ≤ c) (ds : List Int) : best c true ds ≤ best c false ds := by
  cases ds with
  | nil => simp [best]
  | cons z zs =>
    rw [best,best]
    simp only [rise, site, Bool.false_eq_true, ↓reduceIte]
    omega

theorem left_step (hc : 0 ≤ c) (x : Int) (hx : x ≤ 0) (ds : List Int) :
    energy c (x :: ds) = energy c ds := by
  have h := best_true_le hc ds
  unfold energy
  rw [best]
  simp only [site, rise, Bool.false_eq_true, ↓reduceIte]
  omega

theorem right_step (hc : 0 ≤ c) (x : Int) (hx : 0 ≤ x) (p : Bool) (ds : List Int) :
    best c p (ds ++ [x]) = best c p ds := by
  induction ds generalizing p with
  | nil =>
    cases p <;> simp [best,site,rise] <;> omega
  | cons y ys ih =>
    simp only [List.cons_append, best, ih]

structure Orbit where
  d : Int → Int
  last : Nat
  left : ∀ t, t < 0 → d t ≤ 0
  right : ∀ t, (last : Int) < t → 0 ≤ d t

def window (r : Orbit) (s : Int) (n : Nat) := (levels s n).map r.d
def E (r : Orbit) (c s : Int) (n : Nat) := energy c (window r s n)
def rank (r : Orbit) (c : Int) := E r c 0 (r.last + 1)

theorem levels_snoc (s : Int) (n : Nat) :
    levels s (n+1) = levels s n ++ [s+n] := by
  induction n generalizing s with
  | zero => simp [levels]
  | succ n ih =>
    rw [levels, ih, levels, List.cons_append]
    rw [show s+1+(n:Int) = s + ((n+1 : Nat) : Int) by omega]

theorem levels_mem {s x : Int} {n : Nat} :
    x ∈ levels s n ↔ s ≤ x ∧ x < s+n := by
  induction n generalizing s with
  | zero => simp [levels]
  | succ n ih =>
    rw [levels, List.mem_cons, ih]
    omega

theorem levels_unique (s : Int) (n : Nat) : (levels s n).Nodup := by
  induction n generalizing s with
  | zero => simp [levels]
  | succ n ih =>
    rw [levels, List.nodup_cons, levels_mem]
    exact ⟨by omega, ih _⟩

theorem extend_left (r : Orbit) (hc : 0 ≤ c) (s : Int) (hs : s < 0) (n : Nat) :
    E r c s (n+1) = E r c (s+1) n := by
  unfold E window
  rw [levels, List.map_cons, left_step hc _ (r.left s hs)]

theorem extend_right (r : Orbit) (hc : 0 ≤ c) (s : Int) (n : Nat)
    (hs : (r.last : Int) < s+n) : E r c s (n+1) = E r c s n := by
  unfold E energy window
  rw [levels_snoc, List.map_append, List.map_singleton, right_step hc _ (r.right _ hs)]

theorem zero_left (r : Orbit) (hc : 0 ≤ c) (s : Int) (n : Nat)
    (h : s+n ≤ 0) : E r c s n = 0 := by
  induction n generalizing s with
  | zero => rfl
  | succ n ih =>
    rw [extend_left r hc s (by omega)]
    exact ih _ (by omega)

theorem zero_right (r : Orbit) (hc : 0 ≤ c) (s : Int) (n : Nat)
    (h : (r.last : Int) < s) : E r c s n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [extend_right r hc s n (by omega), ih]

theorem full (r : Orbit) (hc : 0 ≤ c) (n : Nat) (h : r.last ≤ n) :
    E r c 0 (n+1) = rank r c := by
  induction n with
  | zero =>
    unfold rank
    rw [show r.last = 0 by omega]
  | succ n ih =>
    by_cases hn : r.last ≤ n
    · rw [extend_right r hc 0 (n+1) (by omega), ih hn]
    · unfold rank
      rw [show r.last = n+1 by omega]

/-- All possibly nonzero starts, each counted once. -/
def starts (r : Orbit) (n : Nat) := levels (1-(n:Int)) n ++ levels 1 r.last

theorem starts_unique (r : Orbit) (n : Nat) : (starts r n).Nodup := by
  unfold starts
  rw [List.nodup_append]
  refine ⟨levels_unique _ _, levels_unique _ _, ?_⟩
  intro a ha b hb
  rw [levels_mem] at ha hb
  omega

theorem outside_zero (r : Orbit) (hc : 0 ≤ c) (s : Int) (n : Nat)
    (h : s ∉ starts r n) : E r c s n = 0 := by
  simp only [starts, List.mem_append, levels_mem] at h
  by_cases hs : s ≤ 0
  · exact zero_left r hc s n (by omega)
  · exact zero_right r hc s n (by omega)

theorem sum_append {α : Type} (a b : List α) (f : α → Int) :
    total (a ++ b) f = total a f + total b f := by
  induction a with
  | nil => simp [total]
  | cons x xs ih =>
    simp only [total, List.cons_append, List.map_cons, List.sum_cons] at *
    omega

theorem shift_sum (s : Int) (n : Nat) (f : Int → Int) :
    total (levels s n) (fun t => f (t+1)) = total (levels (s+1) n) f := by
  induction n generalizing s with
  | zero => rfl
  | succ n ih =>
    have ht := ih (s+1)
    simp only [levels,total,List.map_cons,List.sum_cons] at ht ⊢
    rw [ht]

def orbitSum (r : Orbit) (c : Int) (n : Nat) :=
  total (starts r n) (fun s => E r c s n)

/-- For N ≥ last, extending every length N window produces one new
full-cost window, by shifting exactly the nonpositive starts left. -/
theorem orbit_step (r : Orbit) (hc : 0 ≤ c) (n : Nat) (hn : r.last ≤ n) :
    orbitSum r c (n+1) = orbitSum r c n + rank r c := by
  have neg : total (levels (-(n:Int)) n) (fun s => E r c s (n+1)) =
      total (levels (1-(n:Int)) n) (fun s => E r c s n) := by
    rw [show 1-(n:Int) = -(n:Int)+1 by omega, ← shift_sum]
    apply total_eq
    intro i hi
    rw [levels_mem] at hi
    exact extend_left r hc i (by omega) n
  have pos : total (levels 1 r.last) (fun s => E r c s (n+1)) =
      total (levels 1 r.last) (fun s => E r c s n) := by
    apply total_eq
    intro i hi
    rw [levels_mem] at hi
    exact extend_right r hc i n (by omega)
  simp only [orbitSum, starts, sum_append]
  rw [show 1-((n+1 : Nat) : Int) = -(n:Int) by omega, levels_snoc, sum_append,
      neg, pos, show -(n:Int)+(n:Int) = 0 by omega]
  have hh : total [0] (fun s => E r c s (n+1)) = rank r c := by
    simp [total, full r hc n hn]
  rw [hh]
  omega

def mass (rs : List Orbit) (c : Int) (n : Nat) :=
  total rs (fun r => orbitSum r c n)

def K (rs : List Orbit) (c : Int) := total rs (fun r => rank r c)

def cutoff (rs : List Orbit) := (rs.map Orbit.last).foldr max 0

theorem le_cutoff (rs : List Orbit) (r : Orbit) (h : r ∈ rs) :
    r.last ≤ cutoff rs := by
  induction rs with
  | nil => simp at h
  | cons x xs ih =>
    have eq : cutoff (x :: xs) = max x.last (cutoff xs) := rfl
    rw [eq]
    rcases List.mem_cons.mp h with he | he
    · subst x; omega
    · have := ih he
      omega

theorem mass_step (rs : List Orbit) (hc : 0 ≤ c) (n : Nat) (hn : cutoff rs ≤ n) :
    mass rs c (n+1) = mass rs c n + K rs c := by
  unfold mass K
  rw [← total_add]
  apply total_eq
  intro r hr
  exact orbit_step r hc _ (Nat.le_trans (le_cutoff rs r hr) hn)

def offset (rs : List Orbit) (c : Int) :=
  mass rs c (cutoff rs) - (cutoff rs : Int)*K rs c

theorem exact_affine (rs : List Orbit) (hc : 0 ≤ c) (n : Nat) (hn : cutoff rs ≤ n) :
    mass rs c n = (n : Int)*K rs c + offset rs c := by
  induction n with
  | zero =>
    unfold offset
    rw [show cutoff rs = 0 by omega]
    omega
  | succ n ih =>
    by_cases h : cutoff rs ≤ n
    · rw [mass_step rs hc n h, ih h, Int.natCast_succ, Int.add_mul, Int.one_mul]
      omega
    · unfold offset
      rw [show cutoff rs = n+1 by omega]
      omega

/-- Exact epsilon statement over rational tolerances p/q, written
without division: |f(n)/n - k| < p/q for all sufficiently large n. -/
def NormalizedLimit (f : Nat → Int) (k : Int) : Prop :=
  ∀ p q : Int, 0 < p → 0 < q → ∃ N : Nat, 0 < N ∧
    ∀ n : Nat, N ≤ n →
      -(n : Int)*p < q * (f n - (n : Int)*k) ∧
      q * (f n - (n : Int)*k) < (n : Int)*p

theorem window_limit (rs : List Orbit) (hc : 0 ≤ c) :
    NormalizedLimit (mass rs c) (K rs c) := by
  intro p q hp _
  refine ⟨cutoff rs + (q*offset rs c).natAbs + 1, by omega, ?_⟩
  intro n hn
  have h := Int.mul_le_mul_of_nonneg_left (show 1 ≤ p by omega)
    (Int.natCast_nonneg n)
  rw [Int.mul_one] at h
  have un : mass rs c n - (n:Int)*K rs c = offset rs c := by
    rw [exact_affine rs hc n (by omega)]
    omega
  rw [un, Int.neg_mul]
  omega

/-- The slope is forced, even if another proof uses a different
normalization cutoff for the same all-start window sums. -/
theorem limit_unique (f : Nat → Int) (a b : Int)
    (ha : NormalizedLimit f a) (hb : NormalizedLimit f b) : a = b := by
  obtain ⟨A, hA, wa⟩ := ha 1 2 (by decide) (by decide)
  obtain ⟨B, hB, wb⟩ := hb 1 2 (by decide) (by decide)
  let n := A+B
  have h1 := wa n (by omega)
  have h2 := wb n (by omega)
  rw [Int.mul_one, Int.mul_one] at h1 h2
  have aux (x y : Int) (hx : x < y) : (n:Int)*x + n ≤ (n:Int)*y := by
    have h := Int.mul_le_mul_of_nonneg_left (show x+1 ≤ y by omega) (Int.natCast_nonneg n)
    rw [Int.mul_add, Int.mul_one] at h
    exact h
  rcases Int.lt_trichotomy a b with h | h | h
  · have := aux a b h
    omega
  · exact h
  · have := aux b a h
    omega

end SeifertRanks.Windows
