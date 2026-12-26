import SeifertRanks

/-!
The finite lifetime formula (lines 136–150 of the paper).
Split at a highest vertex. The oldest branch in either piece was born at
that piece's minimum. At the split height the younger of the two dies.
A missing piece is assigned the split height, adding a harmless zero bar.
-/
namespace SeifertRanks

def low (x : Int) (vs : List Int) : Int := vs.foldr min x

theorem low_cons (x y : Int) (vs : List Int) :
    low x (y :: vs) = min y (low x vs) := rfl

theorem low_le (x : Int) (vs : List Int) : low x vs ≤ x := by
  induction vs with
  | nil => exact Int.le_refl _
  | cons y ys ih => rw [low_cons]; omega

theorem low_bound (lo x : Int) (hx : lo ≤ x) (vs : List Int)
    (h : ∀ y ∈ vs, lo ≤ y) : lo ≤ low x vs := by
  induction vs with
  | nil => exact hx
  | cons y ys ih =>
    have hy := h y (by simp)
    have ht := ih (fun u hu => h u (by simp [hu]))
    rw [low_cons]; omega

theorem low_split (x : Int) (ls rs : List Int) :
    low x (ls ++ x :: rs) = min (low x ls) (low x rs) := by
  induction ls with
  | nil => rfl
  | cons y ys ih =>
    rw [List.cons_append, low_cons, ih, low_cons]
    omega

/-- A level strictly above h+c separates the runs on its two sides. -/
theorem hits_split (c h x : Int) (hc : 0 ≤ c) (hx : h+c < x)
    (seen : Bool) (ls rs : List Int) :
    hits c h seen (ls ++ x :: rs) =
      hits c h seen ls + hits c h false rs := by
  induction ls generalizing seen with
  | nil => simp [hits, show ¬ x ≤ h by omega, hx]
  | cons y ys ih =>
    simp only [List.cons_append, hits]
    simp only [ih]
    by_cases hy : y ≤ h
    · simp [hy, Int.add_assoc]
    · by_cases hz : h+c < y <;> simp [hy, hz]

/-- A non-separated interval contributes one iff a vertex is low
enough and the component has not already been counted. -/
theorem hits_connected (c h x : Int) (hx : h < x) (vs : List Int)
    (seen : Bool) (hb : ∀ y ∈ vs, y ≤ h+c) :
    hits c h seen vs = if seen then 0 else if low x vs ≤ h then 1 else 0 := by
  induction vs generalizing seen with
  | nil => simp [hits, low, show ¬ x ≤ h by omega]
  | cons y ys ih =>
    have hy := hb y (by simp)
    have ht := fun z (hz : z ∈ ys) => hb z (by simp [hz])
    rw [hits, low_cons]
    by_cases hle : y ≤ h
    · have hh : min y (low x ys) ≤ h := by omega
      cases seen <;> simp [hle, hh, ih true ht]
    · have hh : min y (low x ys) ≤ h ↔ low x ys ≤ h := by omega
      simp [hle, show ¬ h+c < y by omega, hh, ih seen ht]

def loss (c h : Int) (vs : List Int) : Int :=
  hits 0 h false vs - hits c h false vs

def born (x : Int) (ls rs : List Int) := max (low x ls) (low x rs)

/-- The two old losses plus exactly one iff the new finite bar
satisfies birth ≤ h < death ≤ h+c. -/
theorem loss_split (c h x : Int) (hc : 0 ≤ c) (ls rs : List Int)
    (hpeak : ∀ y ∈ ls ++ x :: rs, y ≤ x) :
    loss c h (ls ++ x :: rs) =
      loss c h ls + loss c h rs + cross h x (max (born x ls rs) (x-c)) := by
  unfold loss
  by_cases hx : x ≤ h
  · rw [hits_connected 0 h (h+1) (by omega) _ false
          (fun y hy => by have := hpeak y hy; omega),
        hits_connected c h (h+1) (by omega) _ false
          (fun y hy => by have := hpeak y hy; omega),
        hits_connected 0 h (h+1) (by omega) ls false
          (fun y hy => by have := hpeak y (by simp [hy]); omega),
        hits_connected c h (h+1) (by omega) ls false
          (fun y hy => by have := hpeak y (by simp [hy]); omega),
        hits_connected 0 h (h+1) (by omega) rs false
          (fun y hy => by have := hpeak y (by simp [hy]); omega),
        hits_connected c h (h+1) (by omega) rs false
          (fun y hy => by have := hpeak y (by simp [hy]); omega)]
    simp [cross, show ¬ h < x by omega]
  · rw [hits_split 0 h x (by omega) (by omega) false ls rs]
    by_cases hu : h+c < x
    · rw [hits_split c h x hc hu false ls rs]
      have hz : ¬ max (born x ls rs) (x-c) ≤ h := by omega
      simp only [cross, hz, false_and, ↓reduceIte]
      omega
    · rw [hits_connected c h x (by omega) _ false
            (fun y hy => by have := hpeak y hy; omega),
          hits_connected c h x (by omega) ls false
            (fun y hy => by have := hpeak y (by simp [hy]); omega),
          hits_connected c h x (by omega) rs false
            (fun y hy => by have := hpeak y (by simp [hy]); omega),
          low_split]
      unfold cross born
      simp only [Bool.false_eq_true, ↓reduceIte]
      repeat' first | split | omega

/-- A recursively certified list of finite lifetimes. The surviving oldest
component has no finite death. A split at any maximum is allowed. -/
inductive Lifetimes : List Int → List Int → Prop where
  | empty : Lifetimes [] []
  | join {ls rs a b : List Int} (x : Int)
      (peak : ∀ y ∈ ls ++ x :: rs, y ≤ x)
      (left : Lifetimes ls a) (right : Lifetimes rs b) :
      Lifetimes (ls ++ x :: rs) ((x - born x ls rs) :: (a ++ b))

private theorem split_max (u : Int) (us : List Int) :
    ∃ ls x rs, u :: us = ls ++ x :: rs ∧ ∀ y ∈ u :: us, y ≤ x := by
  induction us generalizing u with
  | nil => exact ⟨[],u,[],rfl,by simp⟩
  | cons v vs ih =>
    obtain ⟨ls,x,rs,eq,hx⟩ := ih v
    by_cases hu : u ≤ x
    · refine ⟨u :: ls, x, rs, ?_, ?_⟩
      · rw [List.cons_append, ← eq]
      · intro y hy
        rcases List.mem_cons.mp hy with h | h
        · exact h ▸ hu
        · exact hx y h
    · refine ⟨[],u,v::vs,rfl,?_⟩
      intro y hy
      rcases List.mem_cons.mp hy with h | h
      · omega
      · have := hx y h
        omega

theorem lifetimes_exist (vs : List Int) : ∃ ls, Lifetimes vs ls := by
  match vs with
  | [] => exact ⟨[], .empty⟩
  | u :: us =>
    obtain ⟨ls,x,rs,eq,hx⟩ := split_max u us
    obtain ⟨a,ha⟩ := lifetimes_exist ls
    obtain ⟨b,hb⟩ := lifetimes_exist rs
    rw [eq] at hx ⊢
    exact ⟨_, .join x hx ha hb⟩
termination_by vs.length
decreasing_by
  all_goals
    have ht := congrArg List.length eq
    simp only [List.length_cons, List.length_append] at ht ⊢
    omega

private theorem total_append (a b : List Int) (f : Int → Int) :
    total (a ++ b) f = total a f + total b f := by
  induction a with
  | nil => simp [total]
  | cons x xs ih =>
    simp only [total, List.cons_append, List.map_cons, List.sum_cons] at *
    omega

/-- At a merge the new bar contributes min(c,death-birth). -/
theorem loss_total (c : Int) (hc : 0 ≤ c) (lo : Int) (n : Nat)
    {vs bars : List Int} (hl : Lifetimes vs bars)
    (hs : ∀ y ∈ vs, lo ≤ y ∧ y ≤ lo + n) :
    total (levels lo n) (fun h => loss c h vs) =
      total bars (fun l => min c l) := by
  induction hl with
  | empty =>
    simp only [loss, hits, Int.sub_self, total_const, Int.mul_zero]
    rfl
  | @join ls rs a b x peak left right ihl ihr =>
    have hx := hs x (by simp)
    have hls := fun y (hy : y ∈ ls) => hs y (by simp [hy])
    have hrs := fun y (hy : y ∈ rs) => hs y (by simp [hy])
    have bl := low_bound lo x hx.1 ls (fun y hy => (hls y hy).1)
    have br := low_bound lo x hx.1 rs (fun y hy => (hrs y hy).1)
    have hbirth : lo ≤ born x ls rs ∧ born x ls rs ≤ x := by
      unfold born
      have := low_le x ls
      have := low_le x rs
      omega
    have ht : total ((x-born x ls rs) :: (a++b)) (fun l => min c l) =
        min c (x-born x ls rs) + total (a++b) (fun l => min c l) := by
      simp [total]
    simp only [loss_split c _ x hc ls rs peak, total_add, ihl hls, ihr hrs,
      cross_sum, ht, total_append]
    omega

/-- The finite binary optimization identity, without a height bound in
the conclusion. It holds for *every* legal choice among equal peaks. -/
theorem binary (c : Int) (hc : 0 ≤ c) (u : Int) (ds bars : List Int)
    (hl : Lifetimes (u :: tailHeights u ds) bars) :
    energy c ds = total bars (fun l => min c l) := by
  let vs := u :: tailHeights u ds
  obtain ⟨_,x,_,_,hx⟩ := split_max u (tailHeights u ds)
  have hlow : ∃ lo : Int, ∀ y ∈ vs, lo ≤ y := by
    suffices h : ∀ v : List Int, ∃ lo : Int, ∀ y ∈ v, lo ≤ y from h vs
    intro v
    induction v with
    | nil => exact ⟨0, by simp⟩
    | cons y ys ih =>
      obtain ⟨l, hh⟩ := ih
      refine ⟨min y l, ?_⟩
      intro z hz
      rcases List.mem_cons.mp hz with h | h
      · omega
      · have := hh z h
        omega
  obtain ⟨lo, hlo⟩ := hlow
  have hs : ∀ y ∈ u :: tailHeights u ds, lo ≤ y ∧ y ≤ lo + ((x-lo).toNat : Int) := by
    intro y hy
    have := hx y hy
    exact ⟨hlo y hy, by omega⟩
  rw [energy_component_sum c hc lo (x-lo).toNat u ds hs]
  exact loss_total c hc lo (x-lo).toNat hl hs

/-- In particular the lifetime formula always admits a witness. -/
theorem binary_exists (u : Int) (ds : List Int) :
    ∃ bars, Lifetimes (u :: tailHeights u ds) bars ∧
      ∀ c : Int, 0 ≤ c → energy c ds = total bars (fun l => min c l) := by
  obtain ⟨bars, h⟩ := lifetimes_exist (u :: tailHeights u ds)
  exact ⟨bars,h,fun c hc => binary c hc u ds bars h⟩

/-- All bar lengths in a certificate are nonnegative. -/
theorem bar_nonnegative {vs bars : List Int} (hl : Lifetimes vs bars) :
    ∀ l ∈ bars, 0 ≤ l := by
  induction hl with
  | empty => simp
  | @join ls rs a b x peak left right ihl ihr =>
    intro l hh
    rcases List.mem_cons.mp hh with h | h
    · have bl := low_le x ls
      have br := low_le x rs
      unfold born at h
      omega
    · rcases List.mem_append.mp h with ha | hb
      · exact ihl l ha
      · exact ihr l hb

def mult (t : Int) (bars : List Int) : Int :=
  total bars (fun l => if l = t then 1 else 0)

private theorem second_difference (t : Int) (bars : List Int) :
    mult t bars =
      2 * total bars (fun l => min t l) -
      total bars (fun l => min (t-1) l) - total bars (fun l => min (t+1) l) := by
  unfold mult
  induction bars with
  | nil => simp [total]
  | cons z zs ih =>
    simp only [total, List.map_cons, List.sum_cons] at ih ⊢
    by_cases he : z = t
    · rw [if_pos he]; omega
    · rw [if_neg he]; omega

/-- The multiplicity of every positive length is recovered from
three energies. Hence positive lifetimes are independent of all tie choices. -/
theorem mult_energy (u t : Int) (ht : 0 < t) (ds bars : List Int)
    (hl : Lifetimes (u :: tailHeights u ds) bars) :
    mult t bars = 2 * energy t ds - energy (t-1) ds - energy (t+1) ds := by
  rw [second_difference, binary t (by omega) u ds bars hl,
      binary (t-1) (by omega) u ds bars hl, binary (t+1) (by omega) u ds bars hl]

theorem tie_independent (u t : Int) (ht : 0 < t) (ds a b : List Int)
    (ha : Lifetimes (u :: tailHeights u ds) a)
    (hb : Lifetimes (u :: tailHeights u ds) b) :
    mult t a = mult t b := by
  rw [mult_energy u t ht ds a ha, mult_energy u t ht ds b hb]

end SeifertRanks
