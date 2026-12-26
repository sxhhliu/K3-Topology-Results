import Canonical

/-! Seifert fraction rows. Numerators and the central coefficient can
have either sign. Each residue tuple contributes one copy. -/
namespace SeifertRanks.Rows
open Windows Sampling

abbrev Data := List (Nat × Int)
def insertTerm (α : Nat) (ω : Int) (a : Nat) (d : Row) : Row :=
  fun t => d t + ((a:Int)-t*ω)/(α:Int)
def rows (e : Int) : Data → List Row
  | [] => [fun t => -(t*e)]
  | (α,ω)::s => (List.range α).flatMap (fun a => (rows e s).map (insertTerm α ω a))

theorem flat_sum {α β : Type} (xs : List α) (f : α → List β) (g : β → Int) :
    total (xs.flatMap f) g = total xs (fun x => total (f x) g) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [List.flatMap_cons,sum_append,ih]
    simp [total]

theorem expand_sum (e : Int) (α : Nat) (ω : Int) (s : Data) (F : Row → Int) :
    total (rows e ((α,ω)::s)) F =
    total (List.range α) (fun a => total (rows e s) (fun d => F (insertTerm α ω a d))) := by
  rw [rows,flat_sum]
  simp [total,Function.comp_def]

theorem row_total (e m : Int) (s : Data) (F : Row → Int) :
    total (rows e s) (fun d => F (add d m)) = rowSum e (m-1) s F := by
  induction s generalizing F with
  | nil =>
    simp [rows,rowSum,total]
    congr 1
    funext t
    dsimp only [add]
    omega
  | cons p s ih =>
    rcases p with ⟨α,ω⟩
    rw [expand_sum,rowSum]
    apply total_eq
    intro a _
    rw [← ih]
    apply total_eq
    intro d _
    dsimp only
    congr 1
    funext t
    unfold add insertTerm
    omega

theorem rotation (a : Nat) (v : Int) (F : Nat → Int) :
    total (List.range a) (fun i => F (((i:Int)+v) % (a:Int)).toNat) =
      total (List.range a) F := by
  cases a with
  | zero => rfl
  | succ n =>
    let f := fun (x : Int) (i : Nat) => F (((i:Int)+x) % ((n+1:Nat):Int)).toNat
    have step (x : Int) : total (List.range (n+1)) (f (x+1)) =
        total (List.range (n+1)) (f x) := by
      have ha : total (List.range (n+1)) (f x) =
          f x 0 + total (List.range n) (f (x+1)) := by
        rw [List.range_succ_eq_map]
        have he : f x ∘ Nat.succ = f (x+1) := by
          funext i
          dsimp only [f, Function.comp]
          rw [show ((i.succ : Nat):Int)+x = i+(x+1) by omega]
        simp [total,he]
      have hb : f (x+1) n = f x 0 := by
        unfold f
        rw [show (n:Int)+(x+1) = x+((n+1:Nat):Int) by omega]
        simp
      rw [ha,List.range_succ,sum_append]
      simp [total,hb,Int.add_comm]
    have hn (m : Nat) : ∀ x : Int, total (List.range (n+1)) (f (x+m)) =
        total (List.range (n+1)) (f x) := by
      induction m with
      | zero => intro; simp
      | succ m ih =>
        intro x
        rw [show x+((m+1:Nat):Int) = x+m+1 by omega,step,ih]
    have h : total (List.range (n+1)) (f v) = total (List.range (n+1)) (f 0) := by
      rcases Int.le_total 0 v with hv | hv
      · have := hn v.toNat 0
        rwa [show (0:Int)+v.toNat = v by omega] at this
      · have := hn (-v).toNat v
        rw [show v+(-v).toNat = (0:Int) by omega] at this
        exact this.symm
    refine Eq.trans h (total_eq _ ?_)
    intro i hi
    have := List.mem_range.mp hi
    unfold f
    rw [Int.add_zero,Int.emod_eq_of_lt (by omega) (by omega),Int.toNat_natCast]

theorem norm_insert (α : Nat) (hα : 0 < α) (ω r : Int) (a : Nat) (d : Row) :
    norm r (insertTerm α ω a d) =
    insertTerm α ω (((a:Int)+ -(r*ω)) % (α:Int)).toNat (norm r d) := by
  funext t
  let x := (a:Int) - r*ω
  have hr := Int.emod_nonneg x (show (α:Int) ≠ 0 by omega)
  have he : (a:Int) - (r+t)*ω =
      x % (α:Int) - t*ω + (x/(α:Int))*(α:Int) := by
    have := Int.emod_add_mul_ediv x (α:Int)
    unfold x at *
    grind
  simp only [insertTerm,norm,show (a:Int)+ -(r*ω) = x by unfold x;omega,
    Int.toNat_of_nonneg hr,he,Int.add_mul_ediv_right _ _ (show (α:Int) ≠ 0 by omega)]
  unfold x
  omega

theorem rows_invariant (e : Int) (s : Data) : Invariant (rows e s) := by
  induction s with
  | nil =>
    intro r F
    simp [rows,total]
    congr 1
    funext t
    unfold norm
    grind
  | cons p s ih =>
    rcases p with ⟨α,ω⟩
    intro r F
    rw [expand_sum,expand_sum,← rotation α (-(r*ω))
      (fun a => total (rows e s) (fun d => F (insertTerm α ω a d)))]
    apply total_eq
    intro a ha
    have := List.mem_range.mp ha
    simp only [norm_insert α (by omega)]
    exact ih r (fun d => F (insertTerm α ω _ d))

/-- A positive common denominator L. The cleared rational Euler number
is L*e + weighted L s. We use a possibly non-minimal common denominator. -/
def Valid (L : Int) (s : Data) : Prop :=
  ∀ p ∈ s, 0 < p.1 ∧ (p.1:Int) ∣ L
def weighted (L : Int) (s : Data) : Int :=
  total s (fun p => L / (p.1:Int) * p.2)

theorem floor_error (L α : Int) (hL : 0 < L) (hα : 0 < α) (hd : α ∣ L)
    (x y a ω : Int) :
    -(y-x)*(L/α*ω) - L ≤ L * ((a-y*ω)/α - (a-x*ω)/α) := by
  have hq : 0 ≤ L/α := Int.ediv_nonneg (by omega) (by omega)
  have h1 := Int.emod_lt_of_pos (a-y*ω) hα
  have h2 := Int.emod_nonneg (a-x*ω) (show α ≠ 0 by omega)
  have h3 := Int.emod_add_mul_ediv (a-y*ω) α
  have h4 := Int.emod_add_mul_ediv (a-x*ω) α
  have h := Int.mul_le_mul_of_nonneg_left
    (show -(y-x)*ω - α ≤ α*((a-y*ω)/α) - α*((a-x*ω)/α) by grind) hq
  rw [Int.mul_sub,Int.mul_sub (L/α) (α*_),
    ← Int.mul_assoc (L/α) α,Int.ediv_mul_cancel hd, ← Int.mul_assoc (L/α) α,
    Int.ediv_mul_cancel hd] at h
  grind

theorem lower (L e : Int) (hL : 0 < L) (s : Data) (hv : Valid L s)
    (d : Row) (hd : d ∈ rows e s) (x y : Int) :
    -(y-x)*(L*e + weighted L s) - L*s.length ≤ L*(d y - d x) := by
  induction s generalizing d with
  | nil =>
    simp [rows] at hd
    subst d
    simp [weighted,total]
    grind
  | cons p s ih =>
    rcases p with ⟨α,ω⟩
    obtain ⟨ha,hb⟩ := hv (α,ω) (by simp)
    rw [rows] at hd
    obtain ⟨a,_,hh⟩ := List.mem_flatMap.mp hd
    obtain ⟨v,hv',rfl⟩ := List.mem_map.mp hh
    have h1 := ih (fun p hp => hv p (by simp [hp])) v hv'
    have h2 := floor_error L α hL (by change 0 < α at ha;omega) hb x y a ω
    have he : weighted L ((α,ω)::s) = L/(α:Int)*ω + weighted L s := by
      simp [weighted,total]
    rw [he,List.length_cons,Int.natCast_succ]
    unfold insertTerm
    grind

def horizon (L : Int) (s : Data) := (L*s.length).toNat

theorem rows_drift {L e : Int} {s : Data} (hL : 0 < L) (hv : Valid L s)
    (he : L*e + weighted L s < 0) : ∀ d ∈ rows e s, Drift (horizon L s) d := by
  intro d hd x y h
  have hl := lower L e hL s hv d hd x y
  unfold horizon at h
  have hh := Int.mul_le_mul_of_nonneg_left (show 1 ≤ -(L*e + weighted L s) by omega)
    (show 0 ≤ y-x by omega)
  rw [Int.mul_one,Int.mul_neg,← Int.neg_mul] at hh
  have ht : L*0 < L*(d y - d x) := by rw [Int.mul_zero]; omega
  have := Int.lt_of_mul_lt_mul_left ht (Int.le_of_lt hL)
  omega

theorem scaled_valid {L : Int} {s : Data} (hv : Valid L s) (k : Nat) (hk : 0 < k) :
    Valid L (s.map (scale k)) ∧
    weighted L (s.map (scale k)) = (k:Int)*weighted L s := by
  induction s with
  | nil => simp [Valid,weighted,total]
  | cons p s ih =>
    rcases p with ⟨a,w⟩
    have ha : 0 < a := (hv (a,w) (by simp)).1
    have hd : (a:Int) ∣ L := (hv (a,w) (by simp)).2
    obtain ⟨hv',he⟩ := ih (fun p hp => hv p (by simp [hp]))
    let g := k.gcd a
    have hg : 0 < g := Nat.gcd_pos_of_pos_left _ hk
    have hm : g*(a/g) = a := Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _)
    have hp : 0 < a/g := by
      by_cases h : a/g=0
      · rw [h,Nat.mul_zero] at hm; omega
      · exact Nat.pos_of_ne_zero h
    have hm' : (g:Int)*((a/g:Nat):Int) = a := by rw [← Int.natCast_mul,hm]
    have hL : L = (L/a*g)*((a/g:Nat):Int) := by
      rw [Int.mul_assoc,hm',Int.ediv_mul_cancel hd]
    have hq : L / ((a/g:Nat):Int) = L/a*g := by
      conv => lhs; lhs; rw [hL]
      exact Int.mul_ediv_cancel _ (by omega)
    have hw : (g:Int) ∣ (k:Int)*w := Int.dvd_mul_of_dvd_left
      (by exact Int.ofNat_dvd.mpr (Nat.gcd_dvd_left k a))
    rw [List.map_cons]
    constructor
    · intro p h
      rcases List.mem_cons.mp h with rfl | h
      · exact ⟨hp,⟨L/a*g,by rw [Int.mul_comm];exact hL⟩⟩
      · exact hv' _ h
    · have hc (p : Nat × Int) (s : Data) :
          weighted L (p::s) = L/(p.1:Int)*p.2 + weighted L s := by simp [weighted,total]
      rw [hc,hc,he]
      change L/((a/g:Nat):Int)*((k:Int)*w/g) + _ = _
      rw [hq,Int.mul_assoc (L/a),Int.mul_ediv_cancel' hw]
      dsimp only
      grind

/-- K at the level of the Seifert path model. -/
noncomputable def pathK (L e : Int) (s : Data) (c : Int) :=
  R (rows e s) (horizon L s) c

theorem seifert_window {L e c : Int} {s : Data} (hL : 0 < L)
    (hv : Valid L s) (he : L*e + weighted L s < 0) (hc : 0 ≤ c) :
    NormalizedLimit (W (rows e s) c) (pathK L e s c) :=
  state_limit (rows_invariant e s) (rows_drift hL hv he) hc

theorem pathK_independent {L M e c : Int} {s : Data} (hL : 0 < L)
    (hv : Valid L s) (he : L*e + weighted L s < 0) (hc : 0 ≤ c)
    (hM : 0 < M) (hw : Valid M s) (hf : M*e + weighted M s < 0) :
    pathK L e s c = pathK M e s c :=
  limit_unique _ _ _ (seifert_window hL hv he hc) (seifert_window hM hw hf hc)

end SeifertRanks.Rows
