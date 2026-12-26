import Windows
import Sampling

/-! Integer sums for Seifert states. Equal numerical rows coming from
different residue tuples are counted with their full multiplicities. -/
namespace SeifertRanks.Rows

open Windows
abbrev Row := Int → Int
def add (d : Row) (m : Int) : Row := fun t => d t + m
def move (r : Int) (d : Row) : Row := fun t => d (r+t)
def norm (r : Int) (d : Row) : Row := fun t => d (r+t) - d r

variable {α β : Type}

theorem swap (xs : List α) (ys : List β) (f : α → β → Int) :
    total xs (fun x => total ys (f x)) =
    total ys (fun y => total xs (fun x => f x y)) := by
  induction xs with
  | nil => change 0 = total ys (fun _ => 0); rw [total_const,Int.mul_zero]
  | cons x xs ih =>
    have h : ∀ (a : α) (g : α → Int), total (a::xs) g = g a + total xs g :=
      fun _ _ => by simp [total]
    simp only [h, total_add, ih]

theorem pick (xs : List Int) (hn : xs.Nodup) (a : Int) (ha : a ∈ xs)
    (f : Int → Int) : total xs (fun i => if i = a then f i else 0) = f a := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    obtain ⟨hx,ht⟩ := List.nodup_cons.mp hn
    by_cases h : x = a
    · subst x
      have hz : total xs (fun i => if i = a then f i else 0) = total xs (fun _ => 0) :=
        total_eq _ fun i hi => if_neg (fun he : i = a => hx (he ▸ hi))
      rw [total_const, Int.mul_zero] at hz
      simp [total] at hz ⊢
      omega
    · have hh := ih ht ((List.mem_cons.mp ha).resolve_left (Ne.symm h))
      simp [total,h] at hh ⊢
      exact hh

def box (n : Nat) := levels (-(n:Int)) (2*n+1)
theorem in_box {n : Nat} {m : Int} : m ∈ box n ↔ m.natAbs ≤ n := by
  rw [box, levels_mem]
  omega
theorem nodup_box (n : Nat) : (box n).Nodup := levels_unique _ _

def Supported (f : Int → Int) (n : Nat) := ∀ m, f m ≠ 0 → m.natAbs ≤ n

noncomputable def Z (f : Int → Int) : Int := by
  classical
  exact if h : ∃ n, Supported f n then total (box h.choose) f else 0

theorem restrict_sum (xs ys : List Int) (hy : ys.Nodup) (f : Int → Int)
    (h : ∀ i ∈ xs, f i ≠ 0 → i ∈ ys) :
    total xs f = total xs (fun i => total ys (fun j => if j = i then f i else 0)) := by
  apply total_eq
  intro i hi
  by_cases he : f i = 0
  · simp [he, total_const]
  · exact (pick _ hy i (h _ hi he) (fun _ => f i)).symm

theorem Z_eq {f : Int → Int} {n : Nat} (h : Supported f n) :
    Z f = total (box n) f := by
  have ex : ∃ n, Supported f n := ⟨n,h⟩
  rw [Z, dif_pos ex, restrict_sum _ _ (nodup_box n) f (fun i _ hi => in_box.mpr (h i hi)),
    swap, restrict_sum (box n) _ (nodup_box ex.choose) f
      (fun i _ hi => in_box.mpr (ex.choose_spec i hi))]
  apply total_eq
  intro i _
  apply total_eq
  intro j _
  split <;> simp_all [eq_comm]

theorem Z_translate {f : Int → Int} (h : ∃ n, Supported f n) (r : Int) :
    Z (fun m => f (m+r)) = Z f := by
  obtain ⟨n,h⟩ := h
  have hr : Supported (fun m => f (m+r)) (n+r.natAbs) := by
    intro i hi
    have := h _ hi
    omega
  have aux : total (box (n+r.natAbs)) (fun m => f (m+r)) =
      total (box (n+r.natAbs)) (fun m => total (box n) (fun j =>
        if j = m+r then f (m+r) else 0)) := by
    apply total_eq
    intro m _
    by_cases he : f (m+r) = 0
    · simp [he,total_const]
    · exact (pick _ (nodup_box n) (m+r) (in_box.mpr (h _ he)) (fun _ => f (m+r))).symm
  rw [Z_eq hr, Z_eq h, aux, swap]
  apply total_eq
  intro j hjm
  have hj := pick _ (nodup_box (n+r.natAbs)) (j-r)
    (in_box.mpr (by have := in_box.mp hjm; omega)) (fun i => f (i+r))
  rw [Int.sub_add_cancel] at hj
  rw [← hj]
  apply total_eq
  intro i _
  simp only [show j = i+r ↔ i = j-r by omega]

theorem bound (xs : List α) (p : α → Nat → Prop)
    (h : ∀ x ∈ xs, ∃ n, ∀ k ≥ n, p x k) :
    ∃ n, ∀ x ∈ xs, p x n := by
  suffices ∃ n, ∀ k ≥ n, ∀ x ∈ xs, p x k by
    obtain ⟨n,hn⟩ := this
    exact ⟨n,hn n (Nat.le_refl _)⟩
  induction xs with
  | nil => exact ⟨0,by simp⟩
  | cons x xs ih =>
    obtain ⟨n,hn⟩ := h x (by simp)
    obtain ⟨m,hm⟩ := ih (fun y hy => h _ (by simp [hy]))
    refine ⟨n+m,fun k hk y hy => ?_⟩
    rcases List.mem_cons.mp hy with rfl | hy
    · exact hn _ (by omega)
    · exact hm _ (by omega) _ hy

def Compact (F : Row → Int) := ∀ d, ∃ n, Supported (fun m => F (add d m)) n
noncomputable def S (ds : List Row) (F : Row → Int) :=
  total ds (fun d => Z (fun m => F (add d m)))

def Invariant (ds : List Row) : Prop :=
  ∀ (r : Int) (F : Row → Int), total ds (fun d => F (norm r d)) = total ds F

theorem uniform (ds : List Row) {F : Row → Int} (h : Compact F) :
    ∃ n : Nat, ∀ k ≥ n, ∀ d ∈ ds, Supported (fun m => F (add d m)) k := by
  obtain ⟨n,hn⟩ := bound ds (fun d k => Supported (fun m => F (add d m)) k)
    (fun d _ => by
      obtain ⟨k,hk⟩ := h d
      exact ⟨k,fun j hj m hm => Nat.le_trans (hk _ hm) hj⟩)
  exact ⟨n,fun _ hk d hd m hm => Nat.le_trans (hn d hd m hm) hk⟩

theorem S_box (ds : List Row) {F : Row → Int} (h : Compact F) :
    ∃ n : Nat, ∀ k ≥ n, S ds F = total (box k) (fun m => total ds (fun d => F (add d m))) := by
  obtain ⟨n,hn⟩ := uniform ds h
  refine ⟨n,fun k hk => ?_⟩
  rw [swap]
  exact total_eq ds (fun d hd => Z_eq (hn k hk d hd))

theorem S_move {ds : List Row} (hi : Invariant ds) {F : Row → Int}
    (h : Compact F) (r : Int) : S ds (fun d => F (move r d)) = S ds F := by
  unfold S
  rw [← hi r (fun d => Z (fun m => F (add d m)))]
  apply total_eq
  intro d _
  rw [← Z_translate (h (norm r d)) (d r)]
  congr 1
  funext m
  have eq : move r (add d m) = add (norm r d) (m+d r) := by
    funext t
    simp only [move,add,norm]
    omega
  exact congrArg F eq

theorem Compact.moveBy {F : Row → Int} (h : Compact F) (r : Int) :
    Compact (fun d => F (move r d)) := fun d => h (move r d)

theorem Compact.sub {F G : Row → Int} (hf : Compact F) (hg : Compact G) :
    Compact (fun d => F d - G d) := by
  intro d
  obtain ⟨n,hn⟩ := hf d
  obtain ⟨m,hm⟩ := hg d
  refine ⟨n+m,fun i hi => ?_⟩
  dsimp only at hi
  by_cases he : F (add d i) = 0
  · have := hm i (by simp only; omega)
    omega
  · have := hn i he
    omega

theorem S_sub (ds : List Row) {F G : Row → Int} (hf : Compact F) (hg : Compact G) :
    S ds (fun d => F d - G d) = S ds F - S ds G := by
  unfold S
  rw [← total_sub]
  apply total_eq
  intro d _
  obtain ⟨n,hn⟩ := hf d
  obtain ⟨m,hm⟩ := hg d
  obtain ⟨k,hk⟩ := hf.sub hg d
  rw [Z_eq (n:=n+m+k) (fun i hi => Nat.le_trans (hk i hi) (by omega)),
    Z_eq (n:=n+m+k) (fun i hi => Nat.le_trans (hn i hi) (by omega)),
    Z_eq (n:=n+m+k) (fun i hi => Nat.le_trans (hm i hi) (by omega)), total_sub]

theorem Compact.totalOf (xs : List α) {f : α → Row → Int}
    (h : ∀ x ∈ xs, Compact (f x)) : Compact (fun d => total xs (fun x => f x d)) := by
  intro d
  obtain ⟨n,hn⟩ := bound xs (fun x k => Supported (fun m => f x (add d m)) k)
    (fun x hx => by
      obtain ⟨k,hk⟩ := h x hx d
      exact ⟨k,fun j hj m hm => Nat.le_trans (hk _ hm) hj⟩)
  refine ⟨n,fun i hi => ?_⟩
  apply Classical.byContradiction
  intro hh
  apply hi
  have hz : total xs (fun x => f x (add d i)) = total xs (fun _ => 0) :=
    total_eq xs fun x hx => Classical.byContradiction fun he => hh (hn x hx i he)
  dsimp only
  rw [hz,total_const,Int.mul_zero]

theorem S_total (ds : List Row) (xs : List α) {f : α → Row → Int}
    (h : ∀ x ∈ xs, Compact (f x)) :
    S ds (fun d => total xs (fun x => f x d)) = total xs (fun x => S ds (f x)) := by
  obtain ⟨n,hn⟩ := S_box ds (Compact.totalOf xs h)
  obtain ⟨k,hk⟩ := bound xs (fun x k => S ds (f x) =
      total (box (k+n)) (fun i => total ds (fun d => f x (add d i)))) (fun x hx => by
    obtain ⟨j,hj⟩ := S_box ds (h x hx)
    exact ⟨j,fun l hl => hj _ (by omega)⟩)
  rw [hn (k+n) (by omega),total_eq xs hk,swap xs (box _)]
  apply total_eq
  intro i _
  exact swap ds xs (fun d x => f x (add d i))

def cost (c : Int) (n : Nat) (d : Row) := energy c ((levels 0 n).map d)
theorem compact_cost {c : Int} (hc : 0 ≤ c) (n : Nat) : Compact (cost c n) := by
  intro d
  obtain ⟨k,hk⟩ := bound (levels 0 n) (fun t k => (d t).natAbs ≤ k)
    (fun t _ => ⟨(d t).natAbs,fun _ h => h⟩)
  refine ⟨k,fun m hm => ?_⟩
  apply Classical.byContradiction
  intro h
  dsimp only at hm
  apply hm
  unfold cost
  clear hm
  generalize levels 0 n = xs at hk ⊢
  rcases Int.le_total m 0 with hm | hm
  · induction xs with
    | nil => rfl
    | cons t ts ih =>
      have := hk t (by simp)
      rw [List.map_cons, left_step hc _ (by unfold add; omega)]
      exact ih (fun i hi => hk _ (by simp [hi]))
  · have hs : ∀ ds : List Int, (∀ i ∈ ds, 0 ≤ i) → best c false ds = 0 := by
      intro ds
      induction ds with
      | nil => intros; rfl
      | cons x xs ih =>
        intro hh
        have := hh x (by simp)
        have hp := best_nonneg hc true xs
        rw [best,ih (fun i hi => hh _ (by simp [hi]))]
        simp only [site,rise,Bool.false_eq_true,↓reduceIte]
        omega
    have hz := hs (xs.map (add d m)) (by
      intro i hi
      obtain ⟨t,ht,rfl⟩ := List.mem_map.mp hi
      have := hk t ht
      unfold add
      omega)
    exact Int.le_antisymm (Int.le_trans (best_true_le hc _) (Int.le_of_eq hz)) (best_nonneg hc _ _)

theorem S_mono (ds : List Row) {F G : Row → Int} (hf : Compact F) (hg : Compact G)
    (h : ∀ d, F d ≤ G d) : S ds F ≤ S ds G := by
  obtain ⟨n,hn⟩ := S_box ds hf
  obtain ⟨m,hm⟩ := S_box ds hg
  rw [hn (n+m) (by omega),hm (n+m) (by omega)]
  exact total_mono _ fun _ _ => total_mono _ fun _ _ => h _

end SeifertRanks.Rows
