import SeifertRanks
import Barcode
import Comparison
import Windows
import FibreFloors
import Sampling
import Sharpness
import StateSum
import Canonical
import Fractions
import PathSampling
import FillingProbes
import Compute

open SeifertRanks

/- Kernel-reduced examples, using no evaluation oracle. -/
example : energy 3 [] = 0 := by decide
example : energy 1 [-3, 0, 5] = 0 := by decide
example : energy 1 [1,-1] = 1 ∧ energy 1 [1] + energy 1 [-1] = 0 := by decide
example : energy 2 [3,0,-3,3,-3] = 4 := by decide
example : energy 0 [4,-6,8,-1] = 0 := by decide

/-- Two rows with the same entry z, degree m=2. At k=2 both mean bounds
require the sum of the corrections to be exactly 2. -/
def validPoint (w z r : Int) : Prop :=
  w = 2*z - 2 + 1 + r ∧ 0 ≤ r ∧ r ≤ 2

instance (w z r : Int) : Decidable (validPoint w z r) := by
  unfold validPoint
  infer_instance

/-- Deleting only the lower bound, with corrections (0,1) on both rows. -/
theorem withoutLower :
    validPoint 1 1 0 ∧ validPoint (-2) (-1) 1 ∧
    (0+0 : Int) < 2 ∧ (1+1 : Int) = 2 ∧
    energy 2 [1,-2] < energy 1 [1,-1] + energy 1 [1,-1] := by decide

/-- Deleting only the upper bound, with corrections (1,2) on both rows. -/
theorem withoutUpper :
    validPoint 2 1 1 ∧ validPoint (-1) (-1) 2 ∧
    (1+1 : Int) = 2 ∧ (2+2 : Int) > 2 ∧
    energy 2 [2,-1] < energy 1 [1,-1] + energy 1 [1,-1] := by decide

/-- Recovery includes the last value, zero multiplicities and ties. -/
theorem recoveryTest :
    Probes.search (Probes.model [1,2,2,4]) 2 = none ∧
    Probes.search (Probes.model [1,2,2,4]) 3 = some (4,[1,2,0,1]) ∧
    Probes.search (Probes.model []) 0 = some (0,[]) := by decide +kernel

/-- All four fractions have a nontrivial common divisor with k. -/
theorem reductionTest :
    Sampling.product (Nat.gcd 2) [(6,1),(6,1),(6,1),(6,1)] = 16 ∧
    [(6,1),(6,1),(6,1),(6,1)].map (Sampling.scale 2) = [(3,1),(3,1),(3,1),(3,1)] := by
  decide

set_option maxHeartbeats 8000000 in
theorem sourceTest : Rows.computeK 6 (-1) [(6,1),(6,1),(6,1),(6,1)] 2 = 28 := by
  decide +kernel

set_option maxHeartbeats 1000000 in
theorem targetTest : Rows.computeK 6 (-2) [(3,1),(3,1),(3,1),(3,1)] 1 = 1 := by
  decide +kernel

#print axioms SeifertRanks.best_le_price
#print axioms SeifertRanks.best_attained
#print axioms SeifertRanks.energy_is_minimum
#print axioms SeifertRanks.forward_spec
#print axioms SeifertRanks.forward_correct
#print axioms SeifertRanks.total_add
#print axioms SeifertRanks.total_const
#print axioms SeifertRanks.total_mul
#print axioms SeifertRanks.total_mono
#print axioms SeifertRanks.total_eq
#print axioms SeifertRanks.sign_control
#print axioms SeifertRanks.mean_control
#print axioms SeifertRanks.site_bound
#print axioms SeifertRanks.price_bound
#print axioms SeifertRanks.finite_fibre_bound
#print axioms SeifertRanks.clip_zero
#print axioms SeifertRanks.energy_descent
#print axioms SeifertRanks.hits_step
#print axioms SeifertRanks.cross_sum
#print axioms SeifertRanks.hits_tail
#print axioms SeifertRanks.count_sum
#print axioms SeifertRanks.total_sub
#print axioms SeifertRanks.energy_component_sum
#print axioms SeifertRanks.low_cons
#print axioms SeifertRanks.low_le
#print axioms SeifertRanks.low_bound
#print axioms SeifertRanks.low_split
#print axioms SeifertRanks.hits_split
#print axioms SeifertRanks.hits_connected
#print axioms SeifertRanks.loss_split
#print axioms SeifertRanks.lifetimes_exist
#print axioms SeifertRanks.loss_total
#print axioms SeifertRanks.binary
#print axioms SeifertRanks.binary_exists
#print axioms SeifertRanks.bar_nonnegative
#print axioms SeifertRanks.mult_energy
#print axioms SeifertRanks.tie_independent
#print axioms SeifertRanks.lifetime_comparison
#print axioms SeifertRanks.energy_pair
#print axioms SeifertRanks.flat_ok
#print axioms SeifertRanks.fee_sharp
#print axioms SeifertRanks.Windows.best_nonneg
#print axioms SeifertRanks.Windows.best_true_le
#print axioms SeifertRanks.Windows.left_step
#print axioms SeifertRanks.Windows.right_step
#print axioms SeifertRanks.Windows.levels_snoc
#print axioms SeifertRanks.Windows.levels_mem
#print axioms SeifertRanks.Windows.levels_unique
#print axioms SeifertRanks.Windows.extend_left
#print axioms SeifertRanks.Windows.extend_right
#print axioms SeifertRanks.Windows.zero_left
#print axioms SeifertRanks.Windows.zero_right
#print axioms SeifertRanks.Windows.full
#print axioms SeifertRanks.Windows.starts_unique
#print axioms SeifertRanks.Windows.outside_zero
#print axioms SeifertRanks.Windows.sum_append
#print axioms SeifertRanks.Windows.shift_sum
#print axioms SeifertRanks.Windows.orbit_step
#print axioms SeifertRanks.Windows.le_cutoff
#print axioms SeifertRanks.Windows.mass_step
#print axioms SeifertRanks.Windows.exact_affine
#print axioms SeifertRanks.Windows.window_limit
#print axioms SeifertRanks.Windows.limit_unique
#print axioms SeifertRanks.Floors.Layer.expand
#print axioms SeifertRanks.Floors.Layer.base_bounds
#print axioms SeifertRanks.Floors.Layer.point
#print axioms SeifertRanks.Floors.Layer.mean
#print axioms SeifertRanks.Floors.mean_bounds
#print axioms SeifertRanks.Floors.admissible
#print axioms SeifertRanks.Floors.finite_fibre_from_floors
#print axioms SeifertRanks.Sampling.sample_spec
#print axioms SeifertRanks.Sampling.price_sampling
#print axioms SeifertRanks.Sampling.energy_sampling
#print axioms SeifertRanks.Sampling.sample_window
#print axioms SeifertRanks.Sampling.energy_window
#print axioms SeifertRanks.Sampling.floor_reduce
#print axioms SeifertRanks.Sampling.floor_sample
#print axioms SeifertRanks.Sampling.residue_total
#print axioms SeifertRanks.Sampling.gcd_residue_total
#print axioms SeifertRanks.Sampling.factor
#print axioms SeifertRanks.Sampling.rowSum_sampling
#print axioms SeifertRanks.Sharpness.energy_excursion
#print axioms SeifertRanks.Sharpness.mult_one_nonneg
#print axioms SeifertRanks.Sharpness.mult_one_pos
#print axioms SeifertRanks.Sharpness.unit_bar
#print axioms SeifertRanks.Sharpness.rank_mono
#print axioms SeifertRanks.Sharpness.truncation_with_multiplicity
#print axioms SeifertRanks.Sharpness.strict_truncation
#print axioms SeifertRanks.Sharpness.strict_excursion
#print axioms SeifertRanks.Sharpness.RowData.zero_at_origin
#print axioms SeifertRanks.Sharpness.RowData.maximal_drop
#print axioms SeifertRanks.Sharpness.RowData.negative_of_pair
#print axioms SeifertRanks.Sharpness.RowData.nonpositive_left
#print axioms SeifertRanks.Sharpness.RowData.negative_of_energy
#print axioms SeifertRanks.Sharpness.RowData.zero_excursion
#print axioms SeifertRanks.Sharpness.RowData.unit_bar_of_energy
#print axioms SeifertRanks.Sharpness.RowData.source_bars
#print axioms SeifertRanks.Sharpness.RowData.strict_source
#print axioms SeifertRanks.Sharpness.frobenius_eq
#print axioms SeifertRanks.Sharpness.coprime_choice
#print axioms SeifertRanks.Sharpness.family_gap
#print axioms SeifertRanks.Sharpness.family_approx
#print axioms SeifertRanks.Sharpness.RatioInfimum.lower_bounds
#print axioms SeifertRanks.Sharpness.ratio_infimum
#print axioms SeifertRanks.Sharpness.least_order
#print axioms SeifertRanks.Sharpness.family_denominator
#print axioms SeifertRanks.Sharpness.family_infimum
#print axioms SeifertRanks.Sharpness.family_below_target
#print axioms SeifertRanks.Sharpness.singleRow_eq
#print axioms SeifertRanks.Sharpness.single_pair
#print axioms SeifertRanks.Rows.swap
#print axioms SeifertRanks.Rows.pick
#print axioms SeifertRanks.Rows.in_box
#print axioms SeifertRanks.Rows.nodup_box
#print axioms SeifertRanks.Rows.restrict_sum
#print axioms SeifertRanks.Rows.Z_eq
#print axioms SeifertRanks.Rows.Z_translate
#print axioms SeifertRanks.Rows.bound
#print axioms SeifertRanks.Rows.uniform
#print axioms SeifertRanks.Rows.S_box
#print axioms SeifertRanks.Rows.S_move
#print axioms SeifertRanks.Rows.Compact.moveBy
#print axioms SeifertRanks.Rows.Compact.sub
#print axioms SeifertRanks.Rows.S_sub
#print axioms SeifertRanks.Rows.Compact.totalOf
#print axioms SeifertRanks.Rows.S_total
#print axioms SeifertRanks.Rows.compact_cost
#print axioms SeifertRanks.Rows.S_mono
#print axioms SeifertRanks.Rows.unique_first
#print axioms SeifertRanks.Rows.bounded_first
#print axioms SeifertRanks.Rows.gate_on
#print axioms SeifertRanks.Rows.gate_off
#print axioms SeifertRanks.Rows.gate_compact
#print axioms SeifertRanks.Rows.gate_move
#print axioms SeifertRanks.Rows.compact_gain
#print axioms SeifertRanks.Rows.map_move
#print axioms SeifertRanks.Rows.gain_decomp
#print axioms SeifertRanks.Rows.move_add
#print axioms SeifertRanks.Rows.telescope
#print axioms SeifertRanks.Rows.collapse
#print axioms SeifertRanks.Rows.S_congr
#print axioms SeifertRanks.Rows.drift_add
#print axioms SeifertRanks.Rows.state_step
#print axioms SeifertRanks.Rows.state_affine
#print axioms SeifertRanks.Rows.state_limit
#print axioms SeifertRanks.Rows.cutoff_independent
#print axioms SeifertRanks.Rows.flat_sum
#print axioms SeifertRanks.Rows.expand_sum
#print axioms SeifertRanks.Rows.row_total
#print axioms SeifertRanks.Rows.rotation
#print axioms SeifertRanks.Rows.norm_insert
#print axioms SeifertRanks.Rows.rows_invariant
#print axioms SeifertRanks.Rows.floor_error
#print axioms SeifertRanks.Rows.lower
#print axioms SeifertRanks.Rows.rows_drift
#print axioms SeifertRanks.Rows.scaled_valid
#print axioms SeifertRanks.Rows.seifert_window
#print axioms SeifertRanks.Rows.pathK_independent
#print axioms SeifertRanks.Rows.compact_stride
#print axioms SeifertRanks.Rows.sampled_states
#print axioms SeifertRanks.Rows.cost_range
#print axioms SeifertRanks.Rows.cost_ineq
#print axioms SeifertRanks.Rows.sampling_windows
#print axioms SeifertRanks.Rows.slope_order
#print axioms SeifertRanks.Rows.path_sampling
#print axioms SeifertRanks.Rows.path_sampling_product
#print axioms SeifertRanks.Rows.scale_reduced
#print axioms SeifertRanks.Rows.first_exists
#print axioms SeifertRanks.Rows.unique_normalization
#print axioms SeifertRanks.Probes.trunc_zero
#print axioms SeifertRanks.Probes.trunc_cons
#print axioms SeifertRanks.Probes.trunc_mono
#print axioms SeifertRanks.Probes.trunc_nonneg
#print axioms SeifertRanks.Probes.flat_iff
#print axioms SeifertRanks.Probes.multiplicity
#print axioms SeifertRanks.Probes.error_bound
#print axioms SeifertRanks.Probes.ordinary_mono
#print axioms SeifertRanks.Probes.ordinary_nonneg
#print axioms SeifertRanks.Probes.probe_error
#print axioms SeifertRanks.Probes.round_exact
#print axioms SeifertRanks.Probes.unique_nearest
#print axioms SeifertRanks.Probes.seen_eq
#print axioms SeifertRanks.Probes.scan_spec
#print axioms SeifertRanks.Probes.batch_correct
#print axioms SeifertRanks.Probes.search_correct
#print axioms SeifertRanks.Probes.search_terminates
#print axioms SeifertRanks.Probes.first_success
#print axioms SeifertRanks.Probes.no_lengths
#print axioms SeifertRanks.Probes.constant_when_empty
#print axioms SeifertRanks.Probes.two_slopes
#print axioms SeifertRanks.Probes.identifiable
#print axioms SeifertRanks.Probes.width_tie
#print axioms SeifertRanks.Rows.checkFirst_spec
#print axioms SeifertRanks.Rows.centre_bound
#print axioms SeifertRanks.Rows.contribution_eq
#print axioms SeifertRanks.Rows.computeK_correct
#print axioms SeifertRanks.Rows.computeK_sampling
#print axioms withoutLower
#print axioms withoutUpper
#print axioms recoveryTest
#print axioms reductionTest
#print axioms sourceTest
#print axioms targetTest
