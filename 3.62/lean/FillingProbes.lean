import Barcode

/-! Generic lengths from ordinary probes, Dehn filling paper §§4–5.
The decoder sees only f(c,N) = J_c(μ+Nλ), not the witness lists. -/
namespace SeifertRanks.Probes

def trunc (xs : List Nat) (c : Nat) : Int := total xs (fun j => (min c j : Nat))
def top : List Nat → Nat
  | [] => 0
  | j :: js => max j (top js)
def multAt (xs : List Nat) (j : Nat) : Int := mult (j:Int) (xs.map (fun l : Nat => (l:Int)))

theorem trunc_zero (xs : List Nat) : trunc xs 0 = 0 := by
  simp [trunc,total_const]

theorem trunc_cons (j : Nat) (js : List Nat) (c : Nat) :
    trunc (j::js) c = (min c j : Nat) + trunc js c := by simp [trunc,total]

theorem trunc_mono (xs : List Nat) {c b : Nat} (h : c ≤ b) : trunc xs c ≤ trunc xs b :=
  total_mono _ fun _ _ => by omega

theorem trunc_nonneg (xs : List Nat) (c : Nat) : 0 ≤ trunc xs c := by
  rw [← trunc_zero xs]
  exact trunc_mono _ (Nat.zero_le _)

theorem flat_iff (xs : List Nat) (c : Nat) :
    trunc xs c = trunc xs (c+1) ↔ top xs ≤ c := by
  induction xs with
  | nil => simp [trunc,top,total]
  | cons j js ih =>
    have : trunc js c ≤ trunc js (c+1) := trunc_mono js (Nat.le_succ c)
    rw [trunc_cons,trunc_cons,top]
    omega

def diff (g : Nat → Int) (j : Nat) := 2*g j - g (j-1) - g (j+1)

theorem multiplicity (xs : List Nat) {j : Nat} (hj : 0 < j) :
    diff (trunc xs) j = multAt xs j := by
  induction xs with
  | nil => simp [diff,trunc,multAt,mult,total]
  | cons l ls ih =>
    have he : multAt (l::ls) j = (if l = j then 1 else 0) + multAt ls j := by
      simp [multAt,mult,total]
      split <;> split <;> omega
    unfold diff at ih ⊢
    rw [trunc_cons,trunc_cons,trunc_cons,he]
    split <;> omega

def mag (x : Int) : Int := x.natAbs
abbrev Forms := List (Int × Int)
def J (fs : Forms) (N : Int) := total fs (fun p => mag (p.1 + N*p.2))
def tail (fs : Forms) := total fs (fun p => mag p.2)

theorem error_bound (fs : Forms) (N : Int) (hN : 0 ≤ N) :
    -(J fs 0) ≤ J fs N - N * tail fs ∧ J fs N - N * tail fs ≤ J fs 0 := by
  induction fs with
  | nil => simp [J,tail,total]
  | cons p ps ih =>
    obtain ⟨x,y⟩ := p
    have he : mag (N*y) = N * mag y := by
      simp only [mag,Int.natAbs_mul,Int.natCast_mul]
      rw [show (N.natAbs:Int) = N by omega]
    have hh : -mag x ≤ mag (x+N*y) - N * mag y ∧
        mag (x+N*y) - N * mag y ≤ mag x := by
      rw [← he]
      unfold mag
      omega
    simp only [J,tail,total,List.map_cons,List.sum_cons,Int.zero_mul,Int.add_zero] at ih ⊢
    rw [Int.mul_add]
    omega

abbrev Readings := Nat → Int → Int

/-- A finite absolute-value representation at each order, a common
list for the longitudinal coefficient, and the ordinary module at μ.
Order zero is extended by zero. Coefficients may repeat. -/
structure Witness (f : Readings) (xs : List Nat) where
  forms : Nat → Forms
  base : List Nat
  towers : Nat
  positive : ∀ l ∈ xs, 0 < l
  line : ∀ c N, f c N = J (forms c) N
  ordinary : ∀ c, f c 0 = (towers:Int)*c + 2*trunc base c
  longitudinal : ∀ c, tail (forms c) = 2*trunc xs c

variable {f : Readings} {xs : List Nat}

theorem ordinary_mono (w : Witness f xs) {c m : Nat} (h : c ≤ m) :
    f c 0 ≤ f m 0 := by
  rw [w.ordinary,w.ordinary]
  have := Int.mul_le_mul_of_nonneg_left (show (c:Int) ≤ m by omega) (Int.natCast_nonneg w.towers)
  have := trunc_mono w.base h
  omega

theorem ordinary_nonneg (w : Witness f xs) (m : Nat) : 0 ≤ f m 0 := by
  rw [w.ordinary]
  have := Int.mul_nonneg (Int.natCast_nonneg w.towers) (Int.natCast_nonneg m)
  have := trunc_nonneg w.base m
  omega

theorem probe_error (w : Witness f xs) (c : Nat) (N : Int) (h : 0 ≤ N) :
    -(f c 0) ≤ f c N - 2*N*trunc xs c ∧ f c N - 2*N*trunc xs c ≤ f c 0 := by
  have hh := error_bound (w.forms c) N h
  rw [w.longitudinal, ← Int.mul_assoc, Int.mul_comm N 2] at hh
  rw [w.line,w.line]
  exact hh

def radius (f : Readings) (m : Nat) := f m 0 + 1
def rounded (y N : Int) := (y+N)/(2*N)
def seen (f : Readings) (m c : Nat) :=
  if c = 0 then 0 else rounded (f c (radius f m)) (radius f m)

theorem round_exact {y N a : Int} (h : -N < y - 2*N*a ∧ y - 2*N*a < N) :
    rounded y N = a := by
  have hp : 0 < 2*N := by omega
  have hl := (Int.le_ediv_iff_mul_le (a:=a) (b:=y+N) hp).mpr (by rw [Int.mul_comm a];omega)
  have hu := (Int.ediv_lt_iff_lt_mul (a:=y+N) (b:=a+1) hp).mpr
    (by rw [Int.add_mul,Int.one_mul,Int.mul_comm a]; omega)
  unfold rounded
  omega

theorem unique_nearest {y N a b : Int} (h : -N < y - 2*N*a ∧ y - 2*N*a < N)
    (hb : b ≠ a) : mag (y-2*N*a) < mag (y-2*N*b) := by
  have : ¬(-N < y - 2*N*b ∧ y - 2*N*b < N) :=
    fun hh => hb ((round_exact hh).symm.trans (round_exact h))
  unfold mag
  omega

theorem seen_eq (w : Witness f xs) (m c : Nat) (h : c ≤ m) :
    seen f m c = trunc xs c := by
  by_cases he : c = 0
  · subst c; simp [seen,trunc_zero]
  have hh := ordinary_nonneg w m
  have h' := probe_error w c (radius f m) (by unfold radius;omega)
  have := ordinary_mono w h
  rw [seen,if_neg he]
  apply round_exact
  unfold radius at *
  omega

def scan (g : Nat → Int) : Nat → Option Nat
  | 0 => none
  | n+1 => match scan g n with
    | some t => some t
    | none => if g n = g (n+1) then some n else none

theorem scan_spec (g : Nat → Int) (m : Nat) (h : ∀ i ≤ m, g i = trunc xs i) :
    scan g m = if top xs < m then some (top xs) else none := by
  induction m with
  | zero => simp [scan]
  | succ m ih =>
    rw [scan,ih (fun i hi => h _ (by omega)),h m (by omega),h (m+1) (by omega)]
    by_cases ht : top xs < m
    · simp [ht,show top xs < m+1 by omega]
    · simp only [if_neg ht]
      by_cases he : top xs = m
      · simp [flat_iff,he]
      · simp [flat_iff,show ¬top xs ≤ m by omega,show ¬top xs < m+1 by omega]

abbrev Answer := Nat × List Int
def counts (xs : List Nat) : Answer :=
  (top xs, (List.range (top xs)).map (fun j => multAt xs (j+1)))
def batch (f : Readings) (m : Nat) : Option Answer :=
  let g := seen f m
  (scan g m).map fun t => (t,(List.range t).map fun j => diff g (j+1))

theorem batch_correct (w : Witness f xs) (m : Nat) :
    batch f m = if top xs < m then some (counts xs) else none := by
  unfold batch
  dsimp only
  rw [scan_spec _ _ (seen_eq w m)]
  split
  · rename_i h
    simp only [Option.map_some,counts]
    congr 2
    apply List.map_congr_left
    intro j hj
    have := List.mem_range.mp hj
    rw [← multiplicity xs (by omega)]
    unfold diff
    rw [seen_eq w m _ (by omega),seen_eq w m _ (by omega),seen_eq w m _ (by omega)]
  · rfl

/-- Try widths 1,2,...,2^r (doubling), keeping the first success.
The bound r is an iteration budget, never used in the decoder. -/
def search (f : Readings) : Nat → Option Answer
  | 0 => batch f 1
  | r+1 => match search f r with
    | none => batch f (2^(r+1))
    | some ans => some ans

theorem search_correct (w : Witness f xs) (r : Nat) :
    search f r = if top xs < 2^r then some (counts xs) else none := by
  induction r with
  | zero => simpa [search] using batch_correct w 1
  | succ r ih =>
    rw [search,ih]
    by_cases h : top xs < 2^r
    · rw [if_pos h,if_pos (Nat.lt_of_lt_of_le h (Nat.pow_le_pow_right (by decide) (Nat.le_succ r)))]
    · rw [if_neg h]; exact batch_correct w _

theorem search_terminates (w : Witness f xs) :
    search f ((top xs).log2+1) = some (counts xs) := by
  rw [search_correct w, if_pos Nat.lt_log2_self]

theorem first_success (w : Witness f xs) (h : top xs ≠ 0) :
    search f (top xs).log2 = none ∧
    search f ((top xs).log2+1) = some (counts xs) := by
  rw [search_correct w,if_neg (Nat.not_lt.mpr (Nat.log2_self_le h))]
  exact ⟨rfl,search_terminates w⟩

theorem no_lengths (w : Witness f xs) (hs : trunc xs 1 = 0) : xs = [] := by
  cases xs with
  | nil => rfl
  | cons x xs =>
    have := w.positive x (by simp)
    have := trunc_nonneg xs 1
    rw [trunc_cons] at hs
    omega

theorem constant_when_empty (w : Witness f []) (c : Nat) (N : Int) :
    f c N = f c 0 := by
  have h := w.longitudinal c
  have hz : tail (w.forms c) = 0 := by simpa [trunc,total] using h
  rw [w.line,w.line]
  generalize w.forms c = fs at hz ⊢
  induction fs with
  | nil => rfl
  | cons p ps ih =>
    have ht : 0 ≤ tail ps := by
      have h0 := total_mono ps (f:=fun _ => 0) (g:=fun p => mag p.2)
        (fun _ _ => Int.natCast_nonneg _)
      rw [total_const,Int.mul_zero] at h0
      exact h0
    have hh : mag p.2 + tail ps = 0 := by simpa [tail,total] using hz
    have he : p.2 = 0 := by unfold mag at hh; omega
    have ht' : tail ps = 0 := by unfold mag at hh; omega
    have hi := ih ht'
    simp only [J,total,List.map_cons,List.sum_cons,he,Int.mul_zero,Int.add_zero] at hi ⊢
    rw [hi]

theorem two_slopes (w : Witness f xs) :
    f 1 (f 1 0 + 1) = f 1 0 ↔ xs = [] := by
  constructor
  · intro he
    have hh := probe_error w 1 (f 1 0+1) (by have := ordinary_nonneg w 1;omega)
    have hp : 0 < f 1 0 + 1 := by have := ordinary_nonneg w 1;omega
    have hl := trunc_nonneg xs 1
    apply no_lengths w
    by_cases h : 1 ≤ trunc xs 1
    · have ht := Int.mul_le_mul_of_nonneg_left h (show 0 ≤ 2*(f 1 0 + 1) by omega)
      rw [Int.mul_one] at ht
      omega
    · omega
  · intro h; subst xs; exact constant_when_empty w _ _

/-- The decoder is deterministic even with different representatives
of the seminorm and different unknown length lists. -/
theorem identifiable {ys : List Nat} (w : Witness f xs) (v : Witness f ys) :
    counts xs = counts ys := by
  let n := top xs + top ys + 1
  have hx := batch_correct w n
  have hy := batch_correct v n
  rw [if_pos (by unfold n;omega)] at hx hy
  exact Option.some.inj (hx.symm.trans hy)

/-- Every finite positive list has a numerical model with one tower.
No realizability by a three-manifold is asserted. -/
def model (xs : List Nat) (c : Nat) (N : Int) :=
  J [((c:Int),0),(0,2*trunc xs c)] N

def realized (xs : List Nat) (hp : ∀ j ∈ xs, 0 < j) : Witness (model xs) xs where
  forms := fun c => [((c:Int),0),(0,2*trunc xs c)]
  base := []
  towers := 1
  positive := hp
  line := by intros; rfl
  ordinary := by intro c; simp [model,J,trunc,total,mag]
  longitudinal := by
    intro c
    have := trunc_nonneg xs c
    simp [tail,total,mag]
    omega

/-- At width L the probe can hit an exact tie between zero and one.
This is a numerical sharpness example, not the trefoil calculation. -/
theorem width_tie (L : Int) (hL : 0 < L) :
    J [(L,-2)] L = J [(L,-2)] 0 ∧ tail [(L,-2)] = 2 ∧
    mag (J [(L,-2)] L) = mag (J [(L,-2)] L - 2*L) := by
  simp [J,tail,total,mag]
  omega

end SeifertRanks.Probes
