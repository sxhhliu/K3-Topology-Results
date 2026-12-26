import Fractions

/-! Proposition 3.2 for the rank defined by the Seifert path formula. -/
namespace SeifertRanks.Rows
open Windows Sampling

def stride (k : Nat) (d : Row) : Row := fun t => d (k*t)

theorem compact_stride {F : Row → Int} (h : Compact F) (k : Nat) :
    Compact (fun d => F (stride k d)) := fun d => h (stride k d)

theorem sampled_states (k : Nat) (hk : 0 < k) (e : Int) (s : Data)
    {F : Row → Int} (h : Compact F) :
    S (rows e s) (fun d => F (stride k d)) =
      product k.gcd s * S (rows (k*e) (s.map (scale k))) F := by
  obtain ⟨a,ha⟩ := S_box (rows e s) (compact_stride h k)
  obtain ⟨b,hb⟩ := S_box (rows (k*e) (s.map (scale k))) h
  rw [ha (a+b) (by omega),hb (a+b) (by omega),← total_mul]
  apply total_eq
  intro m _
  change total (rows e s) (fun d => (fun v => F (stride k v)) (add d m)) = _
  rw [row_total e m s (fun v => F (stride k v)),row_total]
  exact rowSum_sampling k hk _ _ _ F

theorem cost_range (d : Row) (c : Int) (n : Nat) :
    cost c n d = energy c ((List.range n).map (fun i : Nat => d i)) := by
  have he : levels 0 n = (List.range n).map (fun i : Nat => (i:Int)) := by
    induction n with
    | zero => rfl
    | succ n ih => rw [levels_snoc,List.range_succ,ih]; simp
  simp [cost,he,Function.comp_def]

theorem cost_ineq (k n : Nat) (hk : 0 < k) (c : Int) (hc : 0 ≤ c) (d : Row) :
    total (List.range k) (fun r => cost c n (stride k (move r d))) ≤ cost (k*c) (k*n) d := by
  have hh := energy_window k n hk c hc (fun i : Nat => d i)
  simp only [cost_range,stride,move,Int.natCast_add,Int.natCast_mul] at hh ⊢
  simpa only [Int.add_comm] using hh

theorem sampling_windows (k n : Nat) (hk : 0 < k) (e c : Int) (hc : 0 ≤ c)
    (s : Data) :
    k * (product k.gcd s * W (rows (k*e) (s.map (scale k))) c n) ≤
      W (rows e s) (k*c) (k*n) := by
  have hc' := Int.mul_nonneg (Int.natCast_nonneg k) hc
  let f := fun (r : Nat) (d : Row) => cost c n (stride k (move r d))
  have hp := compact_stride (compact_cost hc n) k
  have hf (r : Nat) (_ : r ∈ List.range k) : Compact (f r) := hp.moveBy r
  have hh := S_mono (rows e s) (Compact.totalOf (List.range k) hf)
    (compact_cost hc' (k*n)) (cost_ineq k n hk c hc)
  rw [S_total _ _ hf] at hh
  have he : total (List.range k) (fun r => S (rows e s) (f r)) =
      total (List.range k) (fun _ => product k.gcd s * W (rows (k*e) (s.map (scale k))) c n) := by
    apply total_eq
    intro r _
    exact Eq.trans (S_move (rows_invariant e s) hp r) (sampled_states k hk e s (compact_cost hc n))
  rw [he,total_const,List.length_range] at hh
  exact hh

theorem slope_order {a b u v : Int} {N : Nat}
    (h : ∀ n : Nat, N ≤ n → (n:Int)*a+u ≤ (n:Int)*b+v) : a ≤ b := by
  by_cases ha : a ≤ b
  · exact ha
  let n := N+(v-u).natAbs+1
  have hn := h n (by omega)
  have ht := Int.mul_le_mul_of_nonneg_left (show b+1 ≤ a by omega) (Int.natCast_nonneg n)
  rw [Int.mul_add,Int.mul_one] at ht
  omega

/-- The scaled row formula with the exact product of the gcds.
No rank inequality, orbit decomposition or window limit is assumed. -/
theorem path_sampling {L e c : Int} {s : Data} (hL : 0 < L) (hv : Valid L s)
    (he : L*e + weighted L s < 0) (hc : 0 ≤ c) (k : Nat) (hk : 0 < k) :
    product k.gcd s * pathK L (k*e) (s.map (scale k)) c ≤ pathK L e s (k*c) := by
  let t := s.map (scale k)
  let X := rows (k*e) t
  let Y := rows e s
  let A := horizon L t
  let B := horizon L s
  let g := (product k.gcd s : Int)
  have hk' : (0:Int) < k := by omega
  obtain ⟨ht,hw⟩ := scaled_valid hv k hk
  have hx : L*(k*e) + weighted L t < 0 := by
    have := Int.mul_lt_mul_of_pos_left he hk'
    rw [Int.mul_zero] at this
    unfold t
    rw [hw,Int.mul_left_comm L (k:Int),← Int.mul_add]
    exact this
  have hc' := Int.mul_nonneg (Int.natCast_nonneg k) hc
  apply Int.le_of_mul_le_mul_left _ hk'
  apply slope_order (N := A+B)
    (u := (k:Int)*(g*(W X c A - (A:Int)*R X A c)))
    (v := W Y (k*c) B - (B:Int)*R Y B (k*c))
  intro n hn
  have hkn := Nat.mul_le_mul_right n (show 1 ≤ k by omega)
  rw [Nat.one_mul] at hkn
  have h := sampling_windows k n hk e c hc s
  rw [state_affine (rows_invariant _ _) (rows_drift hL ht hx) hc n (by change A ≤ n;omega),
    state_affine (rows_invariant _ _) (rows_drift hL hv he) hc' (k*n) (by change B ≤ _;omega),
    Int.natCast_mul] at h
  change (k:Int)*(g*((n:Int)*R X A c + _)) ≤ _ at h
  rw [Int.mul_add g,Int.mul_add (k:Int),Int.mul_left_comm g (n:Int),
      Int.mul_left_comm (k:Int) (n:Int),Int.mul_comm (k:Int) (n:Int),
      Int.mul_assoc (n:Int) (k:Int)] at h
  exact h

theorem path_sampling_product {L e c : Int} {s : Data} (hL : 0 < L) (hv : Valid L s)
    (he : L*e + weighted L s < 0) (hc : 0 ≤ c) (k : Nat) (hk : 0 < k) :
    product id s * pathK L (k*e) (s.map (scale k)) c ≤
      product id (s.map (scale k)) * pathK L e s (k*c) := by
  have h := Int.mul_le_mul_of_nonneg_left (path_sampling hL hv he hc k hk)
    (Int.natCast_nonneg (product id (s.map (scale k))))
  rwa [← Int.mul_assoc,← Int.natCast_mul,Nat.mul_comm, factor] at h

theorem scale_reduced {k a : Nat} (hk : 0 < k) (w : Int)
    (h : w.natAbs.Coprime a) :
    (scale k (a,w)).2.natAbs.Coprime (scale k (a,w)).1 := by
  let g := k.gcd a
  have hd : g ∣ k := Nat.gcd_dvd_left _ _
  have hd' : (g:Int) ∣ (k:Int) := Int.ofNat_dvd.mpr hd
  have hp : 0 < g := Nat.gcd_pos_of_pos_left a hk
  have hq : a/g ∣ a := ⟨g,by rw [Nat.mul_comm,Nat.mul_div_cancel' (Nat.gcd_dvd_right k a)]⟩
  change ((k:Int)*w/g).natAbs.Coprime (a/g)
  rw [Int.mul_comm,Int.mul_ediv_assoc w hd',Int.natAbs_mul,Int.natAbs_ediv_of_dvd hd',
    Int.natAbs_natCast,Int.natAbs_natCast]
  exact (Nat.Coprime.coprime_dvd_right hq h).mul_left (Nat.coprime_div_gcd_div_gcd hp)

/-- Each numerical row has a first positive time. Two equal functions
coming from different states are still counted separately. -/
theorem first_exists {B : Nat} {d : Row} (h : Drift B d) :
    ∃ t : Int, First d t := by
  let p := (B:Int)+1
  have up (n : Nat) : d 0 + n ≤ d (n*p) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Int.natCast_succ,Int.add_mul,Int.one_mul]
      have := h (n*p) (n*p+p) (by unfold p;omega)
      omega
  have down (n : Nat) : d (-(n*p)) + n ≤ d 0 := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Int.natCast_succ,Int.add_mul,Int.one_mul]
      have := h (-(n*p+p)) (-(n*p)) (by unfold p;omega)
      omega
  let n := (d 0).natAbs+1
  let x := -((n:Int)*p) - B
  let y := (n:Int)*p
  have hy : 0 < d y := by
    have := up n
    unfold y
    unfold n at *
    omega
  have hl : ∀ i, i < x → d i ≤ 0 := by
    intro i hi
    have := down n
    have := h i (-(n*p)) (by unfold x at hi;omega)
    unfold n at *
    omega
  have he : x + ((y-x).toNat:Int) = y := by
    have := Int.mul_nonneg (Int.natCast_nonneg n) (show 0 ≤ p by unfold p;omega)
    unfold x y
    omega
  obtain ⟨t,_,_,ht⟩ := bounded_first d x (y-x).toNat hl (by rwa [he])
  exact ⟨t,ht⟩

theorem unique_normalization {B : Nat} {d : Row} (h : Drift B d) :
    ∃ t, First (move t d) 0 ∧ ∀ s, First (move s d) 0 → s = t := by
  have he (s : Int) : First (move s d) 0 ↔ First d s := by
    simp only [First,move,Int.add_zero]
    apply and_congr_right
    intro _
    constructor
    · intro h' i hi
      have := h' (i-s) (by omega)
      rwa [show s+(i-s) = i by omega] at this
    · intro h' i hi
      exact h' _ (by omega)
  obtain ⟨t,ht⟩ := first_exists h
  exact ⟨t,(he _).mpr ht,fun s hs => unique_first ((he s).mp hs) ht⟩

end SeifertRanks.Rows
