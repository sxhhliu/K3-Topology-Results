import StateSum

/-! Decomposing the window increment at the first positive entry. -/
namespace SeifertRanks.Rows
open Windows

def Drift (B : Nat) (d : Row) := ∀ x y : Int, x + B < y → d x < d y
def First (d : Row) (t : Int) := 0 < d t ∧ ∀ i, i < t → d i ≤ 0

theorem unique_first {d : Row} {s t : Int} (hs : First d s) (ht : First d t) : s = t := by
  rcases Int.lt_trichotomy s t with h | h | h
  · have := ht.2 _ h
    exact False.elim ((Int.not_le_of_gt hs.1) this)
  · exact h
  · exact False.elim ((Int.not_le_of_gt ht.1) (hs.2 _ h))

theorem bounded_first (d : Row) (x : Int) (n : Nat)
    (hl : ∀ i, i < x → d i ≤ 0) (hp : 0 < d (x+n)) :
    ∃ t, x ≤ t ∧ t ≤ x+n ∧ First d t := by
  induction n generalizing x with
  | zero =>
    simp only [Int.natCast_zero,Int.add_zero] at hp ⊢
    exact ⟨x,by omega,by omega,hp,hl⟩
  | succ n ih =>
    by_cases hx : 0 < d x
    · exact ⟨x,by omega,by omega,hx,hl⟩
    have he : x + ((n+1:Nat):Int) = x+1+(n:Int) := by omega
    rw [he] at hp ⊢
    obtain ⟨t,h1,h2,h3⟩ := ih (x+1) (by
      intro i hi
      by_cases hi' : i=x
      · subst i; omega
      · exact hl i (by omega)) hp
    exact ⟨t,by omega,h2,h3⟩

noncomputable def gate (t : Int) (F : Row → Int) (d : Row) : Int := by
  classical
  exact if First d t then F d else 0

theorem gate_on {d : Row} {t : Int} (h : First d t) (F : Row → Int) :
    gate t F d = F d := by simp [gate,h]
theorem gate_off {d : Row} {t : Int} (h : ¬First d t) (F : Row → Int) :
    gate t F d = 0 := by simp [gate,h]

theorem gate_compact {F : Row → Int} (hf : Compact F) (t : Int) :
    Compact (gate t F) := by
  intro d
  obtain ⟨n,hn⟩ := hf d
  refine ⟨n,fun i hi => hn _ ?_⟩
  intro he
  apply hi
  simp only [gate]
  split <;> first | exact he | rfl

theorem gate_move (s : Int) (F : Row → Int) (d : Row) :
    gate 0 (fun v => F (move s v)) d = gate (-s) F (move s d) := by
  have he : First (move s d) (-s) ↔ First d 0 := by
    simp only [First,move,show s + -s = 0 by omega]
    apply and_congr_right
    intro _
    constructor
    · intro h i hi
      have := h (i-s) (by omega)
      rwa [show s+(i-s) = i by omega] at this
    · intro h i hi
      exact h _ (by omega)
  by_cases hh : First d 0
  · rw [gate_on hh,gate_on (he.mpr hh)]
  · rw [gate_off hh,gate_off (mt he.mp hh)]

def gain (c : Int) (n : Nat) (d : Row) := cost c (n+1) d - cost c n (move 1 d)
theorem compact_gain {c : Int} (hc : 0 ≤ c) (n : Nat) : Compact (gain c n) :=
  (compact_cost hc (n+1)).sub ((compact_cost hc n).moveBy 1)

theorem map_move (s : Int) (n : Nat) (d : Row) :
    (levels 0 n).map (move s d) = (levels s n).map d := by
  suffices ∀ a : Int, (levels a n).map (move s d) = (levels (s+a) n).map d by
    simpa using this 0
  induction n with
  | zero => intro; rfl
  | succ n ih =>
    intro a
    simp only [levels,List.map_cons,ih,Int.add_assoc,move]

theorem gain_decomp {B : Nat} {c : Int} (hc : 0 ≤ c) (n : Nat)
    (d : Row) (hd : Drift B d) :
    gain c n d = total (levels 0 (B+1)) (fun s => gate (-s) (gain c n) d) := by
  by_cases h : gain c n d = 0
  · have eq : total (levels 0 (B+1)) (fun s => gate (-s) (gain c n) d) =
        total (levels 0 (B+1)) (fun _ => 0) := total_eq _ (fun s _ => by simp [gate,h])
    rw [eq,total_const,Int.mul_zero,h]
  have hp : 0 < d 0 := by
    apply Int.lt_of_not_ge
    intro he
    apply h
    rw [gain,cost,cost,levels,List.map_cons,left_step hc _ he,map_move,Int.zero_add,Int.sub_self]
  have hl : ∀ i, i < -(B:Int) → d i ≤ 0 := by
    intro i hi
    by_cases he : 0 < d i
    · exfalso
      apply h
      have hall : ∀ t, 0 ≤ t → 0 ≤ d t := by
        intro t ht
        have := hd i t (by omega)
        omega
      have hz (a : Int) (ha : 0 ≤ a) (k : Nat) : energy c ((levels a k).map d) = 0 := by
        induction k with
        | zero => rfl
        | succ k ih =>
          unfold energy at ih ⊢
          rw [levels_snoc,List.map_append,List.map_singleton,right_step hc _ (hall _ (by omega)), ih]
      rw [gain,cost,cost,map_move,hz _ (by omega),hz _ (by omega),Int.sub_self]
    · omega
  obtain ⟨t,h1,h2,ht⟩ := bounded_first d (-(B:Int)) B hl (by rw [show -(B:Int)+B = 0 by omega]; exact hp)
  have hmem : -t ∈ levels 0 (B+1) := levels_mem.mpr (by omega)
  rw [← pick _ (levels_unique _ _) _ hmem (fun _ => gain c n d)]
  apply total_eq
  intro s _
  by_cases hs : s = -t
  · subst s; simp [gate,ht]
  · have hne : ¬ First d (-s) := fun f => by have := unique_first ht f; omega
    simp [gate,hne,hs]

theorem move_add (x y : Int) (d : Row) : move y (move x d) = move (x+y) d := by
  funext t
  simp [move,Int.add_assoc]

theorem telescope (f : Int → Int) (a : Int) (n : Nat) :
    total (levels a n) (fun s => f s - f (s+1)) = f a - f (a+n) := by
  induction n generalizing a with
  | zero => simp [levels,total]
  | succ n ih =>
    have he := ih (a+1)
    simp only [levels,total,List.map_cons,List.sum_cons] at he ⊢
    rw [he, show a+1+(n:Int) = a+((n+1:Nat):Int) by omega]
    omega

def reprOrbit {B : Nat} {d : Row} (hd : Drift B d) (h : First d 0) : Orbit where
  d := d
  last := B
  left := h.2
  right := fun t ht => by
    have := hd 0 t (by omega)
    have := h.1
    omega

theorem collapse {B : Nat} {c : Int} (hc : 0 ≤ c) (n : Nat) (hn : B ≤ n)
    (d : Row) (hd : Drift B d) :
    total (levels 0 (B+1)) (fun s => gate 0 (fun v => gain c n (move s v)) d) =
      gate 0 (cost c (B+1)) d := by
  by_cases hf : First d 0
  · let r := reprOrbit hd hf
    have eq (s : Int) (k : Nat) : cost c k (move s d) = E r c s k := by
      rw [cost,map_move]; rfl
    have ht : total (levels 0 (B+1)) (fun s => gate 0 (fun v => gain c n (move s v)) d) =
        total (levels 0 (B+1)) (fun s => E r c s (n+1) - E r c (s+1) (n+1)) := by
      apply total_eq
      intro s hs
      have := levels_mem.mp hs
      rw [gate_on hf]
      dsimp only [gain]
      rw [move_add,eq,eq,extend_right r hc (s+1) n (by change (B:Int) < _; omega)]
    rw [ht,telescope (fun s => E r c s (n+1)), full r hc n hn, zero_right r hc _ _ (by
      change (B:Int) < _; omega), Int.sub_zero,gate_on hf]
    rfl
  · simp [gate,hf,total_const]

noncomputable def W (ds : List Row) (c : Int) (n : Nat) := S ds (cost c n)
/-- The centre in S is 1+b₀. Only rows whose first positive entry
is at zero contribute. The cutoff B bounds all relevant drops. -/
noncomputable def R (ds : List Row) (B : Nat) (c : Int) := S ds (gate 0 (cost c (B+1)))

theorem S_congr (ds : List Row) {F G : Row → Int}
    (he : ∀ d ∈ ds, ∀ m, F (add d m) = G (add d m)) : S ds F = S ds G := by
  apply total_eq
  intro d hd
  exact congrArg Z (funext (he d hd))

theorem drift_add {d : Row} {B : Nat} (hd : Drift B d) (m : Int) : Drift B (add d m) := by
  intro x y h
  exact Int.add_lt_add_right (hd x y h) m

theorem state_step {ds : List Row} {B : Nat} (hi : Invariant ds)
    (hd : ∀ d ∈ ds, Drift B d) {c : Int} (hc : 0 ≤ c) (n : Nat) (hn : B ≤ n) :
    W ds c (n+1) - W ds c n = R ds B c := by
  let xs := levels 0 (B+1)
  have hg := compact_gain hc n
  have hg' (s : Int) (_ : s ∈ xs) : Compact (gate (-s) (gain c n)) := gate_compact hg _
  have hh (s : Int) (_ : s ∈ xs) : Compact (gate 0 (fun d => gain c n (move s d))) :=
    gate_compact (hg.moveBy s) 0
  unfold W R
  rw [← S_move hi (compact_cost hc n) 1, ← S_sub ds (compact_cost hc (n+1))
    ((compact_cost hc n).moveBy 1)]
  calc
    _ = S ds (fun d => total xs (fun s => gate (-s) (gain c n) d)) :=
      S_congr ds fun d h m => gain_decomp hc n _ (drift_add (hd d h) m)
    _ = total xs (fun s => S ds (gate (-s) (gain c n))) := S_total ds xs hg'
    _ = total xs (fun s => S ds (gate 0 (fun d => gain c n (move s d)))) := by
      apply total_eq
      intro s hs
      rw [← S_move hi (hg' s hs) s]
      exact S_congr _ fun _ _ _ => (gate_move _ _ _).symm
    _ = _ := by
      rw [← S_total ds xs hh]
      exact S_congr _ fun d h m => collapse hc n hn _ (drift_add (hd d h) m)

theorem state_affine {ds : List Row} {B : Nat} (hi : Invariant ds)
    (hd : ∀ d ∈ ds, Drift B d) {c : Int} (hc : 0 ≤ c) (n : Nat) (hn : B ≤ n) :
    W ds c n = (n:Int)*R ds B c + (W ds c B - (B:Int)*R ds B c) := by
  induction n with
  | zero => rw [show B = 0 by omega]; omega
  | succ n ih =>
    by_cases hh : B ≤ n
    · have := state_step hi hd hc n hh
      have := ih hh
      rw [Int.natCast_succ,Int.add_mul,Int.one_mul]
      omega
    · rw [show B = n+1 by omega]; omega

theorem state_limit {ds : List Row} {B : Nat} (hi : Invariant ds)
    (hd : ∀ d ∈ ds, Drift B d) {c : Int} (hc : 0 ≤ c) :
    NormalizedLimit (W ds c) (R ds B c) := by
  intro p q hp _
  let b := W ds c B - (B:Int)*R ds B c
  refine ⟨B+(q*b).natAbs+1,by omega,fun n hn => ?_⟩
  have hx : W ds c n - (n:Int)*R ds B c = b := by
    unfold b
    rw [state_affine hi hd hc n (by omega)]
    omega
  have ht := Int.mul_le_mul_of_nonneg_left (show 1 ≤ p by omega) (Int.natCast_nonneg n)
  rw [Int.mul_one] at ht
  rw [hx,Int.neg_mul]
  omega

theorem cutoff_independent {ds : List Row} {B C : Nat} (hi : Invariant ds)
    (hb : ∀ d ∈ ds, Drift B d) (hc : ∀ d ∈ ds, Drift C d) {c : Int} (hu : 0 ≤ c) :
    R ds B c = R ds C c :=
  limit_unique _ _ _ (state_limit hi hb hu) (state_limit hi hc hu)

end SeifertRanks.Rows
