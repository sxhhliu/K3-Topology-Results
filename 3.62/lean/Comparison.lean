import Barcode
/-!
Composition of the finite results and sharpness in the abstract
integer model only. No claim of a Seifert realization of this example.
-/
namespace SeifertRanks

variable {ι : Type}

/-- Compare the lifetime sums directly in any admissible window. -/
theorem lifetime_comparison {m : Int} {ids : List ι}
    (hm : 0 < m) (hk : (ids.length : Int) ≤ m)
    (c : Int) (hc : 0 ≤ c) (ts : List (Column ι))
    (h : ∀ a ∈ ts, Admissible m ids a)
    (bottom : ι → List Int) (top : List Int)
    (hb : ∀ i ∈ ids, Lifetimes (0 :: tailHeights 0 (ts.map fun a => a.z i)) (bottom i))
    (ht : Lifetimes (0 :: tailHeights 0 (ts.map Column.w)) top) :
    total ids (fun i => total (bottom i) (fun l => min c l)) ≤
      total top (fun l => min ((ids.length : Int)*c) l) := by
  have hc' := Int.mul_nonneg (show 0 ≤ (ids.length : Int) by omega) hc
  have eq : total ids (fun i => energy c (ts.map fun a => a.z i)) =
      total ids (fun i => total (bottom i) (fun l => min c l)) := by
    apply total_eq
    intro i hi
    exact binary c hc 0 _ _ (hb i hi)
  rw [← eq, ← binary _ hc' 0 _ _ ht]
  exact finite_fibre_bound hm hk c ts h

theorem energy_pair (a c : Int) (ha : 0 ≤ a) (hc : 0 ≤ c) :
    energy c [a, -a] = min c a := by
  simp only [energy, best, site, rise, Bool.false_eq_true, ↓reduceIte]
  omega

def flatColumn (ι : Type) (m t : Int) : Column ι :=
  ⟨m*t, fun _ => t, fun _ => m-1⟩

theorem flat_ok (ids : List ι) (m t : Int) (hm : 0 < m)
    (hk : (ids.length : Int) = m) :
    Admissible m ids (flatColumn ι m t) := by
  constructor
  · intro i _
    simp only [flatColumn]
    omega
  · intro i _
    simp only [flatColumn]
    omega
  · simp only [flatColumn, total_const, hk, Int.mul_sub, Int.mul_one]; omega
  · simp only [flatColumn, total_const, hk, Int.mul_sub, Int.mul_one]; omega

/-- For k=m copies of [c,-c], every smaller nonnegative fee fails.
Both columns meet all the numerical hypotheses of finite_fibre_bound. -/
theorem fee_sharp (ids : List ι) (m c p : Int)
    (hm : 0 < m) (hk : (ids.length : Int) = m)
    (hc : 0 < c) (hp : 0 ≤ p) (hsmall : p < m*c) :
    ∃ ts : List (Column ι), (∀ a ∈ ts, Admissible m ids a) ∧
      energy p (ts.map Column.w) <
        total ids (fun i => energy c (ts.map fun a => a.z i)) := by
  refine ⟨[flatColumn ι m c, flatColumn ι m (-c)], ?_, ?_⟩
  · intro a ha
    simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
    rcases ha with rfl | rfl <;> apply flat_ok _ _ _ hm hk
  · have hn := Int.mul_nonneg (Int.le_of_lt hm) (Int.le_of_lt hc)
    simp only [List.map_cons, List.map_nil, flatColumn, Int.mul_neg, total_const, hk]
    rw [energy_pair _ _ hn hp, energy_pair _ _ (by omega) (by omega)]
    rw [Int.min_eq_left (Int.le_refl c), Int.min_eq_left (Int.le_of_lt hsmall)]
    exact hsmall

end SeifertRanks
