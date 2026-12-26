import SeifertRanks

/-! Sampling of arbitrary finite integer rows, manuscript lines 193–200. -/
namespace SeifertRanks.Sampling

/-- Read the entries at times r, r+k, r+2k, ... . -/
def sample (k : Nat) : Nat → List Int → List Int
  | _, [] => []
  | 0, z :: zs => z :: sample k (k-1) zs
  | r+1, _ :: zs => sample k r zs

theorem sample_spec (k : Nat) (hk : 0 < k) (ds : List Int) (r t : Nat) :
    (sample k r ds)[t]? = ds[k*t+r]? := by
  induction ds generalizing r t with
  | nil => simp [sample]
  | cons z zs ih =>
    cases r with
    | succ r => simp only [sample, ih, ← Nat.add_assoc, List.getElem?_cons_succ]
    | zero =>
      cases t with
      | zero => simp [sample]
      | succ t =>
        rw [sample, List.getElem?_cons_succ, ih, Nat.mul_succ, Nat.add_zero,
          show k*t+k = k*t+(k-1)+1 by omega, List.getElem?_cons_succ]

private theorem total_append (is js : List Nat) (f : Nat → Int) :
    total (is ++ js) f = total is f + total js f := by
  induction is with
  | nil => simp [total]
  | cons i is ih =>
    simp only [total, List.cons_append, List.map_cons, List.sum_cons] at *
    omega

private theorem total_last (n : Nat) (f : Nat → Int) :
    total (List.range (n+1)) f = total (List.range n) f + f n := by
  rw [List.range_succ, total_append]
  simp [total]

/-- Charging an extra transition allows us to synchronize preceding bits. -/
private theorem price_change (c : Int) (hc : 0 ≤ c) (p b : Bool)
    (x : Nat → Bool) (ds : List Int) :
    price c p x ds ≤ rise c p b + price c b x ds := by
  cases ds with
  | nil => cases p <;> cases b <;> simp [price, rise, hc]
  | cons z zs =>
    have h : rise c p (x 0) ≤ rise c p b + rise c b (x 0) := by
      cases p <;> cases b <;> cases x 0 <;> simp [rise, hc]
    simp only [price]
    omega

def rowPrice (k : Nat) (c : Int) (p : Bool) (x : Nat → Bool)
    (ds : List Int) (r : Nat) :=
  price c p (fun t => x (k*t+r)) (sample k r ds)

/-- For any labeling, restrict it to all k progressions. At the first
entry only class zero pays a site cost. Each other class can switch
its previous bit for at most one copy of the original rise fee. -/
theorem price_sampling (k : Nat) (hk : 0 < k) (c : Int) (hc : 0 ≤ c)
    (p : Bool) (x : Nat → Bool) (ds : List Int) :
    total (List.range k) (rowPrice k c p x ds) ≤ price (k*c) p x ds := by
  cases k with
  | zero => omega
  | succ n =>
    induction ds generalizing x p with
    | nil => unfold rowPrice; simp [sample, price, total_const]
    | cons z zs ih =>
      let y := fun i => x (i+1)
      let b := x 0
      let f := rowPrice (n+1) c b y zs
      let g := rowPrice (n+1) c p y zs
      have h0 : rowPrice (n+1) c p x (z :: zs) 0 =
          site b z + rise c p b + f n := by
        simp [rowPrice, sample, price, f, b, y, Nat.mul_succ, Nat.add_assoc]
      have hs : rowPrice (n+1) c p x (z :: zs) ∘ Nat.succ = g := by
        funext i
        simp [rowPrice, g, sample, y, Nat.add_assoc]
      have he : total (List.range (n+1)) (rowPrice (n+1) c p x (z :: zs)) =
          site b z + rise c p b + f n + total (List.range n) g := by
        rw [List.range_succ_eq_map]
        simp only [total, List.map_cons, List.sum_cons, List.map_map, h0, hs]
      have ht := ih b y
      rw [total_last] at ht
      change total (List.range n) f + f n ≤ _ at ht
      have hu : total (List.range n) g ≤
          total (List.range n) (fun i => rise c p b + f i) :=
        total_mono _ fun _ _ => price_change c hc p b _ _
      rw [total_add, total_const, List.length_range] at hu
      have hr : rise ((↑(n+1 : Nat) : Int)*c) p b = (n : Int)*rise c p b + rise c p b := by
        cases p <;> cases b <;> simp [rise, Int.add_mul]
      rw [he, price]
      change _ ≤ site b z + rise ((↑(n+1 : Nat) : Int)*c) p b +
        price ((↑(n+1 : Nat) : Int)*c) b y zs
      rw [hr]
      omega

/-- The sampling inequality for every window, even a partial last block. -/
theorem energy_sampling (k : Nat) (hk : 0 < k) (c : Int) (hc : 0 ≤ c)
    (ds : List Int) :
    total (List.range k) (fun r => energy c (sample k r ds)) ≤
      energy (k*c) ds := by
  obtain ⟨x,hx⟩ := (energy_is_minimum (k*c) ds).1
  rw [← hx]
  refine Int.le_trans ?_ (price_sampling k hk c hc true x ds)
  exact total_mono _ fun _ _ => best_le_price c true _ _

/-- A window of length k*N decomposes into k windows of length N. -/
theorem sample_window (k N r : Nat) (hr : r < k) (d : Nat → Int) :
    sample k r ((List.range (k*N)).map d) =
      (List.range N).map (fun t => d (k*t+r)) := by
  apply List.ext_getElem?
  intro t
  rw [sample_spec k (by omega), List.getElem?_map, List.getElem?_map]
  by_cases ht : t < N
  · have h := Nat.mul_le_mul_left k ht
    rw [Nat.mul_succ] at h
    rw [List.getElem?_range (show k*t+r < k*N by omega), List.getElem?_range ht]
    rfl
  · have h := Nat.mul_le_mul_left k (Nat.not_lt.mp ht)
    rw [List.getElem?_eq_none (by rw [List.length_range]; omega),
        List.getElem?_eq_none (by rw [List.length_range]; omega)]
    rfl

theorem energy_window (k N : Nat) (hk : 0 < k) (c : Int) (hc : 0 ≤ c)
    (d : Nat → Int) :
    total (List.range k) (fun r => energy c ((List.range N).map (fun t => d (k*t+r)))) ≤
      energy (k*c) ((List.range (k*N)).map d) := by
  refine Int.le_trans (Int.le_of_eq ?_) (energy_sampling k hk c hc _)
  apply total_eq
  intro r hr
  rw [sample_window k N r (List.mem_range.mp hr)]

/-- Floor reduction for a common divisor, valid for signed numerators. -/
theorem floor_reduce (a v α g : Int) (hg : 0 < g) (hv : g ∣ v) (hα : g ∣ α) :
    (a - v) / α = (a / g - v / g) / (α / g) := by
  rw [← Int.sub_ediv_of_dvd a hv, Int.ediv_ediv_of_nonneg (Int.le_of_lt hg),
      Int.mul_ediv_cancel' hα]

/-- In particular take g = gcd(k,α). -/
theorem floor_sample (a t k ω α : Int) (hk : 0 < k) :
    let g : Int := k.gcd α
    (a - t*k*ω) / α = (a / g - t*(k*ω / g)) / (α / g) := by
  let g : Int := k.gcd α
  have hgk : g ∣ k := Int.gcd_dvd_left _ _
  have hg : 0 < g := by
    have hz : g ≠ 0 := fun h => by rw [h] at hgk; simp at hgk; omega
    unfold g at hz ⊢
    omega
  have hd : g ∣ k*ω := Int.dvd_mul_of_dvd_left hgk
  rw [Int.mul_assoc, floor_reduce a _ α g hg (Int.dvd_mul_of_dvd_right hd) (Int.gcd_dvd_right _ _),
    Int.mul_ediv_assoc t hd]

/-- Summing an arbitrary observable over a reduced residue gives exactly
g copies of each target term, one for each remainder in [0,g). -/
theorem residue_total (g : Nat) (hg : 0 < g) (n : Nat) (F : Nat → Int) :
    total (List.range (g*n)) (fun a => F (a/g)) = g * total (List.range n) F := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    rw [Nat.mul_succ, List.range_add, total_append, ih, total_last, Int.mul_add]
    have h : total (List.range g |>.map (fun j => g*n+j)) (fun a => F (a/g)) =
        total (List.range g) (fun _ => F n) := by
      unfold total
      rw [List.map_map]
      apply total_eq
      intro j hj
      simp [Nat.mul_add_div hg, Nat.div_eq_of_lt (List.mem_range.mp hj)]
    rw [h, total_const, List.length_range]

theorem gcd_residue_total (k α : Nat) (hk : 0 < k) (F : Nat → Int) :
    let g := k.gcd α
    total (List.range α) (fun a => F (a/g)) = g * total (List.range (α/g)) F := by
  have h := residue_total _ (Nat.gcd_pos_of_pos_left α hk) (α/(k.gcd α)) F
  rw [Nat.mul_div_cancel' (Nat.gcd_dvd_right k α)] at h
  exact h

/-- Pairs are (denominator, numerator). Sum F over all residue tuples
with centre m, using the row from the paper at all integer times. -/
def rowSum (e m : Int) : List (Nat × Int) → ((Int → Int) → Int) → Int
  | [], F => F (fun t => 1 + m - t*e)
  | (α,ω) :: s, F =>
    total (List.range α) (fun a => rowSum e m s (fun v =>
      F (fun t => v t + (a - t*ω) / (α : Int))))

def scale (k : Nat) (p : Nat × Int) : Nat × Int :=
  (p.1 / (k.gcd p.1), k*p.2 / (k.gcd p.1 : Int))

def product (f : Nat → Nat) : List (Nat × Int) → Nat
  | [] => 1
  | (α,_) :: s => f α * product f s

theorem factor (k : Nat) (s : List (Nat × Int)) :
    product (k.gcd) s * product id (s.map (scale k)) = product id s := by
  induction s with
  | nil => rfl
  | cons p s ih =>
    rcases p with ⟨α,ω⟩
    simp only [product, List.map_cons, scale, id_eq]
    rw [Nat.mul_mul_mul_comm, ih, Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _)]

/-- After the time shift has been made, sampling multiplies every
observable of the reduced rows by the product of the gcds. -/
theorem rowSum_sampling (k : Nat) (hk : 0 < k) (e m : Int)
    (s : List (Nat × Int)) (F : (Int → Int) → Int) :
    rowSum e m s (fun v => F (fun t => v (k*t))) =
      product k.gcd s * rowSum (k*e) m (s.map (scale k)) F := by
  induction s generalizing F with
  | nil =>
    simp only [rowSum, List.map_nil, product, Int.natCast_one, Int.one_mul]
    congr 1
    funext t
    rw [Int.mul_comm (k : Int), Int.mul_assoc]
  | cons p s ih =>
    rcases p with ⟨α,ω⟩
    let g := k.gcd α
    let G := fun (a : Nat) => rowSum (k*e) m (s.map (scale k)) (fun v =>
      F (fun t => v t + (a - t*((k:Int)*ω / g)) / ((α/g : Nat) : Int)))
    have h : rowSum e m ((α,ω) :: s) (fun v => F (fun t => v (k*t))) =
        total (List.range α) (fun a => (product k.gcd s : Int)*G (a/g)) := by
      rw [rowSum]
      apply total_eq
      intro a _
      unfold G
      rw [← ih]
      congr 1
      funext v
      congr 1
      funext t
      have hd := floor_sample a t k ω α (by omega)
      simp only [Int.gcd_natCast_natCast] at hd
      simp only [Int.mul_comm (k : Int) (t : Int), hd,
        Int.natCast_ediv, g]
    rw [h, total_mul, gcd_residue_total k α hk G, product, Int.natCast_mul,
      Int.mul_assoc, Int.mul_left_comm (product k.gcd s : Int)]
    rfl

end SeifertRanks.Sampling
