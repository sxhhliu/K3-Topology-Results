import PathSampling

/-! Finite, executable version of the Seifert path rank. -/
namespace SeifertRanks.Rows
open Windows Sampling

def checkFirst (B : Nat) (d : Row) : Bool :=
  decide (0 < d 0) && (levels (-((B:Int)+1)) (B+1)).all (fun t => decide (d t ≤ 0))

theorem checkFirst_spec {B : Nat} {d : Row} (hd : Drift B d) :
    checkFirst B d = true ↔ First d 0 := by
  simp only [checkFirst,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true,levels_mem,First]
  constructor
  · rintro ⟨hp,hl⟩
    refine ⟨hp,fun t ht => ?_⟩
    by_cases h : -((B:Int)+1) ≤ t
    · exact hl t (by omega)
    · have := hd t (-1) (by omega)
      have := hl (-1) (by omega)
      omega
  · exact fun ⟨hp,hl⟩ => ⟨hp,fun t h => hl t (by omega)⟩

def radius (d : Row) := (d 0).natAbs + (d (-1)).natAbs

theorem centre_bound {d : Row} {m : Int} (hf : First (add d m) 0) :
    m.natAbs ≤ radius d := by
  have h1 := hf.1
  have h2 := hf.2 (-1) (by decide)
  unfold add at h1 h2
  unfold radius
  omega

def contribution (B : Nat) (c : Int) (d : Row) :=
  total (box (radius d)) (fun m =>
    if checkFirst B (add d m) then forward c 0 0 ((levels 0 (B+1)).map (add d m)) else 0)

theorem contribution_eq {B : Nat} {c : Int} {d : Row} (hc : 0 ≤ c) (hd : Drift B d) :
    contribution B c d = Z (fun m => gate 0 (cost c (B+1)) (add d m)) := by
  have hh : Supported (fun m => gate 0 (cost c (B+1)) (add d m)) (radius d) := by
    intro m hm
    by_cases hf : First (add d m) 0
    · exact centre_bound hf
    · exact False.elim (hm (gate_off hf _))
  rw [Z_eq hh,contribution]
  apply total_eq
  intro m _
  have h := checkFirst_spec (drift_add hd m)
  by_cases ht : First (add d m) 0
  · rw [if_pos (h.mpr ht),gate_on ht,forward_correct c hc]; rfl
  · rw [if_neg (mt h.mp ht),gate_off ht]

/-- Inputs (α,ω) stand for ω/α. For a certified value one must check
positive L, Valid L s, negative cleared Euler number and c ≥ 0. -/
def computeK (L e : Int) (s : Data) (c : Int) :=
  total (rows e s) (contribution (horizon L s) c)

theorem computeK_correct {L e c : Int} {s : Data} (hL : 0 < L) (hv : Valid L s)
    (he : L*e + weighted L s < 0) (hc : 0 ≤ c) :
    computeK L e s c = pathK L e s c :=
  total_eq _ (fun _ hd => contribution_eq hc (rows_drift hL hv he _ hd))

theorem computeK_sampling {L e c : Int} {s : Data} (hL : 0 < L) (hv : Valid L s)
    (he : L*e + weighted L s < 0) (hc : 0 ≤ c) (k : Nat) (hk : 0 < k) :
    product k.gcd s * computeK L (k*e) (s.map (scale k)) c ≤ computeK L e s (k*c) := by
  obtain ⟨hv',hw⟩ := scaled_valid hv k hk
  have he' : L*(k*e) + weighted L (s.map (scale k)) < 0 := by
    rw [hw,Int.mul_left_comm L (k:Int),← Int.mul_add]
    have := Int.mul_lt_mul_of_pos_left he (show (0:Int) < k by omega)
    rwa [Int.mul_zero] at this
  rw [computeK_correct hL hv' he' hc,computeK_correct hL hv he (Int.mul_nonneg
    (Int.natCast_nonneg k) hc)]
  exact path_sampling hL hv he hc k hk

end SeifertRanks.Rows
