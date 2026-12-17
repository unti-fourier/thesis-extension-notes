/-
Sharp trimming of linearly ordered blocks, n ≥ 5.

The original TrimDP input follows the three additional imports verbatim.
Its probability measure, ordered cuts on EReal, and strict adjacent
inversions are used by both the bound and the attaining family.
The remaining modules in this file reconstruct the scalar estimates and
the normalized two-pass construction from the audited argument.
The public mathematical statement for this check is SharpTrimming.sharp_trimming.
-/
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Positivity
import Mathlib.MeasureTheory.Group.Measure
import Mathlib.MeasureTheory.Function.Floor
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Data.Real.Archimedean
import Mathlib.Order.Interval.Set.Disjoint
import Mathlib.Tactic.FieldSimp
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Constructions.BorelSpace.Real
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Instances.EReal.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

open MeasureTheory Set Filter
open scoped Topology ENNReal
noncomputable section
namespace TrimDP

structure Law where
  μ : Measure ℝ
  prob : IsProbabilityMeasure μ
  atomless : NoAtoms μ

attribute [instance] Law.prob Law.atomless

def lower (t : EReal) := {x : ℝ | (x:EReal) < t}
def piece (s t : EReal) := {x : ℝ | s ≤ (x:EReal) ∧ (x:EReal) < t}
def mass (P : Law) (t : EReal) := P.μ.real (lower t)

theorem lower_meas (t : EReal) : MeasurableSet (lower t) :=
  measurableSet_lt continuous_coe_real_ereal.measurable measurable_const

theorem lower_mono {s t : EReal} (h : s ≤ t) : lower s ⊆ lower t :=
  fun _ hx => lt_of_lt_of_le hx h

theorem coe_ae_ne (P : Law) (t : EReal) : ∀ᵐ (x : ℝ) ∂P.μ, (x:EReal) ≠ t := by
  filter_upwards [P.μ.ae_ne t.toReal] with x hx
  intro he
  exact hx (by rw [← he, EReal.toReal_coe])

theorem mass_bot (P : Law) : mass P ⊥ = 0 := by simp [mass, lower]
theorem mass_top (P : Law) : mass P ⊤ = 1 := by simp [mass, lower]
theorem mass_mono (P : Law) : Monotone (mass P) :=
  fun _ _ h => measureReal_mono (lower_mono h)

theorem piece_mass (P : Law) {s t : EReal} (hst : s ≤ t) :
    P.μ.real (piece s t) = mass P t - mass P s := by
  have hp : piece s t = lower t \ lower s := by
    ext x
    change (s ≤ (x:EReal) ∧ (x:EReal) < t) ↔ (x:EReal) < t ∧ ¬ (x:EReal) < s
    rw [not_lt, and_comm]
  rw [hp, measureReal_diff (lower_mono hst) (lower_meas s)]
  rfl

theorem mass_cont (P : Law) : Continuous (mass P) := by
  let f (t : EReal) := (lower t).indicator (fun _ => (1:ℝ))
  have he : mass P = fun t => ∫ x, f t x ∂P.μ := by
    funext t
    rw [show f t = (lower t).indicator (fun _ => (1:ℝ)) from rfl,
      integral_indicator_const _ (lower_meas t), smul_eq_mul, mul_one]
    rfl
  rw [he, continuous_iff_continuousAt]
  intro t
  refine tendsto_integral_filter_of_dominated_convergence
    (μ := P.μ) (F := f) (f := f t) (fun _ => (1:ℝ)) ?_ ?_ (integrable_const _) ?_
  · exact Eventually.of_forall fun u =>
      ((integrable_const (1:ℝ)).indicator (lower_meas u)).aestronglyMeasurable
  · exact Eventually.of_forall fun u => Eventually.of_forall fun x => by
      by_cases h : x ∈ lower u <;> simp [f,h]
  · filter_upwards [coe_ae_ne P t] with x h
    apply tendsto_const_nhds.congr'
    rcases lt_or_gt_of_ne h with hlt | hgt
    · filter_upwards [eventually_gt_nhds hlt] with s hs
      simp [f, lower, hlt, hs]
    · filter_upwards [eventually_lt_nhds hgt] with s hs
      simp [f, lower, not_lt.mpr hgt.le, not_lt.mpr hs.le]

def running (f : EReal → ℝ) (t : EReal) : ℝ :=
  sSup ((fun s => f (min t s)) '' univ)

theorem running_cont {f : EReal → ℝ} (hf : Continuous f) : Continuous (running f) :=
  isCompact_univ.continuous_sSup (f := fun t s => f (min t s))
    (hf.comp (continuous_fst.min continuous_snd))

theorem running_spec {f : EReal → ℝ} (hf : Continuous f) (t : EReal) :
    (∃ s ≤ t, running f t = f s) ∧ ∀ s ≤ t, f s ≤ running f t := by
  have hc : Continuous (fun s => f (min t s)) := hf.comp (continuous_const.min continuous_id)
  obtain ⟨s,_,hs,hh⟩ := isCompact_univ.exists_sSup_image_eq_and_ge univ_nonempty hc.continuousOn
  refine ⟨⟨min t s,min_le_left _ _,hs⟩,?_⟩
  intro u hu
  unfold running
  rw [hs]
  simpa only [min_eq_right hu] using hh u (mem_univ _)

theorem running_mono {f : EReal → ℝ} (hf : Continuous f) : Monotone (running f) := by
  intro s t h
  obtain ⟨u,hu,he⟩ := (running_spec hf s).1
  exact he.trans_le ((running_spec hf t).2 u (hu.trans h))

def G (P : ℕ → Law) : ℕ → EReal → ℝ
  | 0 => fun _ => 0
  | i+1 => fun t => mass (P i) t + running (fun s => G P i s - mass (P i) s) t

variable (P : ℕ → Law)

theorem G_cont (i : ℕ) : Continuous (G P i) := by
  induction i with
  | zero => exact continuous_const
  | succ i ih => exact (mass_cont (P i)).add (running_cont (ih.sub (mass_cont (P i))))

theorem G_step (i : ℕ) {s t : EReal} (h : s ≤ t) :
    G P i s + (P i).μ.real (piece s t) ≤ G P (i+1) t := by
  have hx := (running_spec ((G_cont P i).sub (mass_cont (P i))) t).2 s h
  rw [G, piece_mass _ h]
  linarith only [hx]

theorem G_attain_step (i : ℕ) (t : EReal) :
    ∃ s ≤ t, (i = 0 → s = ⊥) ∧ G P (i+1) t = G P i s + (P i).μ.real (piece s t) := by
  obtain ⟨s,h,he⟩ := (running_spec ((G_cont P i).sub (mass_cont (P i))) t).1
  have ha : G P (i+1) t = G P i s + (P i).μ.real (piece s t) := by
    simp only [G, piece_mass _ h, he]
    ring
  by_cases hi : i = 0
  · subst i
    refine ⟨⊥,bot_le,fun _ => rfl, le_antisymm ?_ (G_step P 0 bot_le)⟩
    rw [ha, piece_mass _ h, piece_mass _ bot_le, mass_bot, G]
    have h0 : 0 ≤ mass (P 0) s := measureReal_nonneg
    linarith
  · exact ⟨s,h,fun hh => (hi hh).elim,ha⟩

theorem G_spread (i : ℕ) {s t : EReal} (hst : s ≤ t) :
    mass (P i) t - mass (P i) s ≤ G P (i+1) t - G P (i+1) s := by
  have h := running_mono ((G_cont P i).sub (mass_cont (P i))) hst
  simp only [G]
  linarith only [h]

theorem G_mono (i : ℕ) : Monotone (G P (i+1)) := by
  intro s t h
  exact sub_nonneg.mp ((sub_nonneg.mpr (mass_mono (P i) h)).trans (G_spread P i h))

theorem G_index (t : EReal) : Monotone (fun i => G P i t) := by
  apply monotone_nat_of_le_succ
  intro i
  exact (le_add_of_nonneg_right measureReal_nonneg).trans (G_step P i (le_refl t))

theorem G_nonneg (i : ℕ) (t : EReal) : 0 ≤ G P i t :=
  G_index P t (Nat.zero_le i)

def legal (n : ℕ) (t : EReal) (c : ℕ → EReal) : Prop :=
  c 0 = ⊥ ∧ c n = t ∧ ∀ i < n, c i ≤ c (i+1)

def score (n : ℕ) (c : ℕ → EReal) : ℝ :=
  ∑ i ∈ Finset.range n, (P i).μ.real (piece (c i) (c (i+1)))

theorem cut_upper (n : ℕ) (c : ℕ → EReal) (h : ∀ i < n, c i ≤ c (i+1)) :
    score P n c ≤ G P n (c n) := by
  induction n with
  | zero => simp [score,G]
  | succ n ih =>
    rw [score, Finset.sum_range_succ]
    exact (add_le_add (ih (fun i hi => h i (by omega))) le_rfl).trans
      (G_step P n (h n (by omega)))

theorem cut_attain (n : ℕ) (t : EReal) (h0 : n = 0 → t = ⊥) :
    ∃ c, legal n t c ∧ score P n c = G P n t := by
  induction n generalizing t with
  | zero =>
    exact ⟨fun _ => ⊥, ⟨rfl,(h0 rfl).symm,fun _ _ => le_rfl⟩,by simp [score,G]⟩
  | succ n ih =>
    obtain ⟨s,hs,hzero,he⟩ := G_attain_step P n t
    obtain ⟨c,⟨hc,hcs,hmon⟩,hv⟩ := ih s hzero
    let b (i : ℕ) := if i = n+1 then t else c i
    have hb (i : ℕ) (hi : i ≤ n) : b i = c i := if_neg (by omega)
    have ht : b (n+1) = t := if_pos rfl
    refine ⟨b,⟨(hb 0 (Nat.zero_le _)).trans hc,ht,?_⟩,?_⟩
    · intro i hi
      by_cases h : i = n
      · subst i
        rw [ht,hb n le_rfl,hcs]
        exact hs
      · rw [hb i (by omega),hb (i+1) (by omega)]
        exact hmon i (by omega)
    · rw [score,Finset.sum_range_succ,he,← hv,ht,hb n le_rfl,hcs,score]
      congr 1
      refine Finset.sum_congr rfl ?_
      intro i hi
      have hx := Finset.mem_range.mp hi
      rw [hb i hx.le,hb (i+1) (by omega)]

def T (n : ℕ) := G P n ⊤

theorem T_greatest {n : ℕ} (hn : 1 ≤ n) :
    IsGreatest (score P n '' {c | legal n ⊤ c}) (T P n) := by
  obtain ⟨c,hc,he⟩ := cut_attain P n ⊤ (by omega)
  refine ⟨⟨c,hc,he⟩,?_⟩
  rintro _ ⟨b,hb,rfl⟩
  exact (cut_upper P n b hb.2.2).trans_eq (by rw [hb.2.1]; rfl)

theorem T_range {n : ℕ} (hn : 1 ≤ n) : T P n ∈ Icc (1:ℝ) (n:ℝ) := by
  constructor
  · have h := G_step P 0 (show (⊥:EReal) ≤ ⊤ from bot_le)
    rw [G,piece_mass _ bot_le,mass_top,mass_bot,zero_add,sub_zero] at h
    exact h.trans (G_index P ⊤ hn)
  · obtain ⟨c,_,he⟩ := (T_greatest P hn).1
    rw [← he,score]
    calc
      _ ≤ ∑ _i ∈ Finset.range n, (1:ℝ) := Finset.sum_le_sum fun _ _ => measureReal_le_one
      _ = (n:ℝ) := by simp

def coord (i : ℕ) (x : ℝ) := G P (i+1) (x:EReal)

theorem coord_meas (i : ℕ) : Measurable (coord P i) :=
  ((G_cont P (i+1)).comp continuous_coe_real_ereal).measurable

theorem coord_range {n i : ℕ} (hi : i < n) (x : ℝ) :
    coord P i x ∈ Icc (0:ℝ) (T P n) :=
  ⟨G_nonneg P _ _, (G_mono P i (show (x:EReal) ≤ ⊤ from le_top)).trans
    (G_index P ⊤ (show i+1 ≤ n from hi))⟩

theorem coord_pair (i : ℕ) {x y : ℝ} (hxy : x ≤ y) : coord P i x ≤ coord P (i+1) y :=
  (G_mono P i (EReal.coe_le_coe_iff.mpr hxy)).trans
    (G_index P (y:EReal) (Nat.le_succ _))

theorem preimage_mass (i : ℕ) (a b : ℝ) :
    (P i).μ (coord P i ⁻¹' Icc a b) ≤ ENNReal.ofReal (b-a) := by
  let K := G P (i+1) ⁻¹' Icc a b
  have hc : IsCompact K := (isClosed_Icc.preimage (G_cont P (i+1))).isCompact
  rcases K.eq_empty_or_nonempty with he | h
  · have hem : coord P i ⁻¹' Icc a b = ∅ := by
      ext x
      change (x:EReal) ∈ K ↔ _
      simp [he]
    rw [hem,measure_empty]
    exact zero_le _
  obtain ⟨l,hl⟩ := hc.exists_isLeast h
  obtain ⟨r,hr⟩ := hc.exists_isGreatest h
  have hlr := hl.2 hr.1
  have hsub : coord P i ⁻¹' Icc a b ≤ᵐ[(P i).μ] piece l r := by
    filter_upwards [coe_ae_ne (P i) r] with x hx
    intro hx'
    have hxK : (x:EReal) ∈ K := hx'
    exact ⟨hl.2 hxK,lt_of_le_of_ne (hr.2 hxK) hx⟩
  have hl' : a ≤ G P (i+1) l := hl.1.1
  have hr' : G P (i+1) r ≤ b := hr.1.2
  apply (measure_mono_ae hsub).trans
  rw [← ofReal_measureReal (μ := (P i).μ) (s := piece l r), piece_mass _ hlr]
  exact ENNReal.ofReal_le_ofReal ((G_spread P i hlr).trans (sub_le_sub hr' hl'))

theorem domination_of_Icc {ν : Measure ℝ}
    (h : ∀ a b, ν (Icc a b) ≤ ENNReal.ofReal (b-a)) : ν ≤ volume := by
  rw [Real.volume_eq_stieltjes_id, ← Measure.toOuterMeasure_le, StieltjesFunction.measure]
  change ν.toOuterMeasure ≤ StieltjesFunction.id.outer
  apply OuterMeasure.le_ofFunction.mpr
  intro s
  rw [StieltjesFunction.length_eq]
  refine le_iInf fun a => le_iInf fun b => le_iInf fun hs => ?_
  have hsub : s ⊆ Icc a b := by
    intro x hx
    have hn : ¬ IsBot x := by
      intro hb
      exact (lt_irrefl x) ((hb (x-1)).trans_lt (by linarith))
    exact Ioc_subset_Icc_self (hs ⟨hx,hn⟩)
  exact (measure_mono (μ := ν) hsub).trans (h a b)

theorem coord_map_le (i : ℕ) : (P i).μ.map (coord P i) ≤ volume := by
  apply domination_of_Icc
  intro a b
  rw [Measure.map_apply (coord_meas P i) measurableSet_Icc]
  exact preimage_mass P i a b

def image (i : ℕ) : Law where
  μ := (P i).μ.map (coord P i)
  prob := Measure.isProbabilityMeasure_map (coord_meas P i).aemeasurable
  atomless := ⟨fun x => le_antisymm ((coord_map_le P i {x}).trans_eq (measure_singleton x))
    (zero_le _)⟩

def fits (L : ℝ) (Q : Law) : Prop := Q.μ ≤ volume.restrict (Ico 0 L)

theorem image_fits {n i : ℕ} (hi : i < n) : fits (T P n) (image P i) := by
  have hc : ∀ᵐ x ∂(image P i).μ, x ∈ Icc (0:ℝ) (T P n) := by
    change ∀ᵐ x ∂(P i).μ.map (coord P i), x ∈ Icc (0:ℝ) (T P n)
    exact (ae_map_iff (coord_meas P i).aemeasurable measurableSet_Icc).mpr
      (Eventually.of_forall (coord_range P hi))
  have ho : ∀ᵐ x ∂(image P i).μ, x ∈ Ico (0:ℝ) (T P n) := by
    filter_upwards [hc,(image P i).μ.ae_ne (T P n)] with x hx hx'
    exact ⟨hx.1,lt_of_le_of_ne hx.2 hx'⟩
  unfold fits
  calc
    _ = (image P i).μ.restrict (Ico 0 (T P n)) := (Measure.restrict_eq_self_of_ae_mem ho).symm
    _ ≤ _ := Measure.restrict_mono subset_rfl (coord_map_le P i)

def bad := {z : ℝ × ℝ | z.2 < z.1}
def inv (Q R : Law) := (Q.μ.prod R.μ).real bad
def energy (n : ℕ) := ∑ i ∈ Finset.range (n-1), inv (P i) (P (i+1))

theorem bad_meas : MeasurableSet bad := measurableSet_lt measurable_snd measurable_fst

theorem image_inversion (i : ℕ) :
    inv (image P i) (image P (i+1)) ≤ inv (P i) (P (i+1)) := by
  change (((P i).μ.map (coord P i)).prod ((P (i+1)).μ.map (coord P (i+1)))).real bad ≤ _
  rw [Measure.map_prod_map _ _ (coord_meas P i) (coord_meas P (i+1)), measureReal_def,
    Measure.map_apply ((coord_meas P i).prodMap (coord_meas P (i+1))) bad_meas]
  apply measureReal_mono (μ := (P i).μ.prod (P (i+1)).μ) (s₂ := bad)
  intro z hz
  exact lt_of_not_ge (fun h => not_lt_of_ge (coord_pair P i h) hz)

theorem dp_compression {n : ℕ} (hn : 1 ≤ n) :
    IsGreatest (score P n '' {c | legal n ⊤ c}) (T P n) ∧
    T P n ∈ Icc (1:ℝ) (n:ℝ) ∧
    (∀ i < n, fits (T P n) (image P i)) ∧
    energy (image P) n ≤ energy P n :=
  ⟨T_greatest P hn, T_range P hn, fun _ hi => image_fits P hi,
    Finset.sum_le_sum fun i _ => image_inversion P i⟩

structure Box (L : ℝ) where
  law : Law
  inside : fits L law

def tile (c : ℝ) : Law where
  μ := volume.restrict (Ico c (c+1))
  prob := ⟨by rw [Measure.restrict_apply_univ, Real.volume_Ico]; simp⟩
  atomless := inferInstance

theorem eq_law {P Q : Law} (h : P.μ = Q.μ) : P = Q := by
  cases P
  cases Q
  congr

theorem tile_fits {L c : ℝ} (hc : 0 ≤ c) (he : c+1 ≤ L) : fits L (tile c) :=
  Measure.restrict_mono (Ico_subset_Ico hc he) le_rfl

theorem fits_ae {L : ℝ} {X : Law} (h : fits L X) : ∀ᵐ x ∂X.μ, x ∈ Ico 0 L :=
  ae_mono h (ae_restrict_mem measurableSet_Ico)

theorem fits_le {L : ℝ} {X : Law} (h : fits L X) : X.μ ≤ volume :=
  le_trans h Measure.restrict_le_self

def F (X : Law) (t : ℝ) := X.μ.real (Iio t)

theorem F_range (X : Law) (t : ℝ) : F X t ∈ Icc (0:ℝ) 1 :=
  ⟨measureReal_nonneg,measureReal_le_one⟩

theorem F_mono (X : Law) : Monotone (F X) :=
  fun _ _ h => measureReal_mono (Iio_subset_Iio h)

theorem F_int (X Y : Law) : Integrable (F X) Y.μ := by
  apply (integrable_const (μ := Y.μ) (1:ℝ)).mono' (F_mono X).measurable.aestronglyMeasurable
  exact Eventually.of_forall fun x => by
    rw [Real.norm_eq_abs,abs_of_nonneg (F_range X x).1]
    exact (F_range X x).2

theorem F_inc {L : ℝ} {X : Law} (h : fits L X) {s t : ℝ} (hst : s ≤ t) :
    F X t - F X s ≤ t-s := by
  have he : F X t - F X s = X.μ.real (Ico s t) := by
    rw [F,F,← measureReal_diff (Iio_subset_Iio hst) measurableSet_Iio,Iio_diff_Iio]
  rw [he,← Real.volume_real_Ico_of_le hst]
  exact ENNReal.toReal_mono (by simp) (fits_le h _)

theorem F_outside {L : ℝ} {X : Law} (h : fits L X) :
    F X 0 = 0 ∧ F X L = 1 := by
  constructor
  · have hz : X.μ (Iio 0) = 0 := by
      have he : Iio (0:ℝ) =ᵐ[X.μ] (∅ : Set ℝ) := by
        filter_upwards [fits_ae h] with x hx
        exact propext (iff_of_false (not_lt.mpr hx.1) (notMem_empty x))
      exact (measure_congr he).trans measure_empty
    simp [F,measureReal_def,hz]
  · have he : Iio L =ᵐ[X.μ] univ := by
      filter_upwards [fits_ae h] with x hx
      exact propext (iff_of_true hx.2 (mem_univ x))
    exact (measureReal_congr he).trans probReal_univ

theorem tile_cdf (c t : ℝ) : F (tile c) t = max (min (c+1) t - c) 0 := by
  change (volume.restrict (Ico c (c+1))).real (Iio t) = _
  rw [measureReal_restrict_apply measurableSet_Iio,inter_comm,Ico_inter_Iio,Real.volume_real_Ico]

theorem slice_left (X Y : Law) : inv X Y = ∫ x, F Y x ∂X.μ := by
  have hi : Integrable (bad.indicator (fun _ => (1:ℝ))) (X.μ.prod Y.μ) :=
    (integrable_const _).indicator bad_meas
  have he : inv X Y = ∫ p, bad.indicator (fun _ => (1:ℝ)) p ∂X.μ.prod Y.μ := by
    rw [integral_indicator_const _ bad_meas, smul_eq_mul,mul_one]
    rfl
  rw [he,integral_prod _ hi]
  apply integral_congr_ae
  exact Eventually.of_forall fun x => by
    have heq : (fun y => bad.indicator (fun _ => (1:ℝ)) (x,y)) =
        (Iio x).indicator (fun _ => (1:ℝ)) := by
      ext y
      simp [indicator,bad]
    change (∫ y, bad.indicator (fun _ => (1:ℝ)) (x,y) ∂Y.μ) = F Y x
    rw [heq,integral_indicator_const _ measurableSet_Iio,smul_eq_mul,mul_one]
    rfl

theorem slice_right (X Y : Law) : inv X Y = 1 - ∫ y, F X y ∂Y.μ := by
  have hi : Integrable (bad.indicator (fun _ => (1:ℝ))) (X.μ.prod Y.μ) :=
    (integrable_const _).indicator bad_meas
  have he : inv X Y = ∫ p, bad.indicator (fun _ => (1:ℝ)) p ∂X.μ.prod Y.μ := by
    rw [integral_indicator_const _ bad_meas, smul_eq_mul,mul_one]
    rfl
  have heq : inv X Y = ∫ y, 1 - F X y ∂Y.μ := by
    rw [he,integral_prod_symm _ hi]
    apply integral_congr_ae
    exact Eventually.of_forall fun y => by
      have he' : (fun x => bad.indicator (fun _ => (1:ℝ)) (x,y)) =
          (Ioi y).indicator (fun _ => (1:ℝ)) := by
        ext x
        simp [indicator,bad]
      change (∫ x, bad.indicator (fun _ => (1:ℝ)) (x,y) ∂X.μ) = 1 - F X y
      rw [he', integral_indicator_const _ measurableSet_Ioi,smul_eq_mul,mul_one,
        ← compl_Iic,probReal_compl_eq_one_sub measurableSet_Iic,
        ← measureReal_congr (Iio_ae_eq_Iic (μ := X.μ) (a := y))]
      rfl
  rw [heq,integral_sub (integrable_const _) (F_int X Y),integral_const,probReal_univ,one_smul]

theorem ends_CDF {L : ℝ} {X : Law} (h : fits L X) (t : ℝ) :
    F (tile (L-1)) t ≤ F X t ∧ F X t ≤ F (tile 0) t := by
  obtain ⟨h0,hL⟩ := F_outside h
  obtain ⟨hl,hu⟩ := F_range X t
  rw [tile_cdf,tile_cdf,sub_zero,sub_add_cancel]
  constructor
  · apply max_le _ hl
    rcases le_total t L with h1 | h1
    · rw [min_eq_right h1]
      linarith [F_inc h h1]
    · rw [min_eq_left h1]
      linarith [F_mono X h1]
  · rw [zero_add]
    rcases le_total t 0 with h1 | h1
    · exact (F_mono X h1).trans (h0.trans_le (le_max_right _ _))
    exact (le_min hu (by linarith [F_inc h h1])).trans (le_max_left _ _)

theorem left_end {L : ℝ} {X : Law} (h : fits L X) (Y : Law) :
    inv (tile 0) Y ≤ inv X Y := by
  rw [slice_right, slice_right]
  exact sub_le_sub_left (integral_mono (F_int X Y) (F_int (tile 0) Y)
    (fun t => (ends_CDF h t).2)) _

theorem right_end {L : ℝ} {X : Law} (h : fits L X) (Y : Law) :
    inv Y (tile (L-1)) ≤ inv Y X := by
  rw [slice_left, slice_left]
  exact integral_mono (F_int _ _) (F_int _ _) (fun t => (ends_CDF h t).1)


theorem crossing {L : ℝ} {X : Law} (h : fits L X) (z : ℝ) :
    let c := z - F X z
    (∀ t ≤ z, F (tile c) t ≤ F X t) ∧ (∀ t ≥ z, F X t ≤ F (tile c) t) := by
  intro c
  constructor
  · intro t ht
    have htc : t ≤ c + 1 := by unfold c; linarith [(F_range X z).2]
    rw [tile_cdf,min_eq_right htc]
    apply max_le _ (F_range X t).1
    unfold c
    linarith [F_inc h ht]
  · intro t ht
    rw [tile_cdf]
    apply le_trans _ (le_max_left _ _)
    apply le_sub_iff_add_le.mpr
    apply le_min
    · linarith [(F_range X t).2]
    · unfold c
      linarith [F_inc h ht]

theorem region_compare {L : ℝ} (X Y Z : Law) (hy : fits L Y) (b : ℝ)
    (hpos : ∀ t ∈ Ico b (b+1), F Z t ≤ F X t)
    (hneg : ∀ t ∉ Ico b (b+1), F X t ≤ F Z t) :
    inv (tile b) Z + inv Z Y ≤ inv (tile b) X + inv X Y := by
  let D (x : ℝ) := F X x - F Z x
  have hi (W : Law) : Integrable D W.μ := (F_int X W).sub' (F_int Z W)
  have hsub : (∫ x, D x ∂Y.μ) ≤ ∫ x, D x ∂(tile b).μ := by
    have hbound : Y.μ.restrict (Ico b (b+1)) ≤ (tile b).μ :=
      Measure.restrict_mono subset_rfl (fits_le hy)
    have hp : 0 ≤ᵐ[(tile b).μ] D := by
      have he : ∀ᵐ x ∂(tile b).μ, x ∈ Ico b (b+1) := ae_restrict_mem measurableSet_Ico
      filter_upwards [he] with t ht using sub_nonneg.mpr (hpos t ht)
    calc
      _ ≤ ∫ x, (Ico b (b+1)).indicator D x ∂Y.μ := by
        apply integral_mono (hi Y) ((hi Y).indicator measurableSet_Ico)
        intro t
        by_cases ht : t ∈ Ico b (b+1)
        · rw [indicator_of_mem ht]
        · rw [indicator_of_notMem ht]
          exact sub_nonpos.mpr (hneg t ht)
      _ = ∫ x in Ico b (b+1), D x ∂Y.μ := integral_indicator measurableSet_Ico
      _ ≤ _ := integral_mono_measure hbound hp (hi (tile b))
  unfold D at hsub
  rw [integral_sub (F_int X Y) (F_int Z Y),
    integral_sub (F_int X (tile b)) (F_int Z (tile b))] at hsub
  rw [slice_left (tile b) Z, slice_left (tile b) X, slice_right Z Y,slice_right X Y]
  linarith only [hsub]

theorem pack_at_zero {L : ℝ} (hL : 1 ≤ L) (X Y : Box L) :
    ∃ c : ℝ, 0 ≤ c ∧ c ≤ 1 ∧ c+1 ≤ L ∧
      inv (tile 0) (tile c) + inv (tile c) Y.law ≤
        inv (tile 0) X.law + inv X.law Y.law := by
  obtain ⟨hl,hr⟩ := crossing X.inside 1
  obtain ⟨ha,hb⟩ := F_range X.law 1
  refine ⟨1-F X.law 1,by linarith,by linarith,
    by linarith [(F_outside X.inside).2,F_inc X.inside hL],?_⟩
  apply region_compare _ _ _ Y.inside
  · exact fun t ht => hl t (by linarith [ht.2])
  · intro t ht
    by_cases h0 : t < 0
    · exact (F_mono X.law h0.le).trans ((F_outside X.inside).1.trans_le (F_range _ _).1)
    exact hr t (le_of_not_gt (fun ht' => ht ⟨le_of_not_gt h0,by linarith⟩))

theorem inv_compl (X Y : Law) : inv X Y + inv Y X = 1 := by
  rw [slice_right X Y,slice_left Y X]
  ring

theorem pack_at_end {L : ℝ} (hL : 1 ≤ L) (X Y : Box L) :
    ∃ c : ℝ, 0 ≤ c ∧ c ≤ 1 ∧ c+1 ≤ L ∧
      inv Y.law (tile (L-1-c)) + inv (tile (L-1-c)) (tile (L-1)) ≤
        inv Y.law X.law + inv X.law (tile (L-1)) := by
  let c := F X.law (L-1)
  have hc : c ∈ Icc (0:ℝ) 1 := F_range _ _
  have ht : c+1 ≤ L := by
    unfold c
    linarith [(F_outside X.inside).1, F_inc X.inside (show 0 ≤ L-1 by linarith)]
  refine ⟨c,hc.1,hc.2,ht,?_⟩
  let Z := tile (L-1-c)
  obtain ⟨hl,hr⟩ := crossing X.inside (L-1)
  have hh : inv (tile (L-1)) X.law + inv X.law Y.law ≤
      inv (tile (L-1)) Z + inv Z Y.law := by
    apply region_compare _ _ _ Y.inside
    · exact fun t ht' => hr t ht'.1
    · intro t ht'
      by_cases hl' : t ≤ L-1
      · exact hl t hl'
      have htL : L ≤ t := le_of_not_gt (fun hh => ht' ⟨by linarith,by linarith⟩)
      exact (F_range Z t).2.trans ((F_outside X.inside).2.symm.trans_le (F_mono X.law htL))
  change inv Y.law Z + inv Z (tile (L-1)) ≤ _
  linarith only [hh,inv_compl Y.law Z,inv_compl Y.law X.law,
    inv_compl Z (tile (L-1)),inv_compl X.law (tile (L-1))]

def fold (L a x : ℝ) : ℝ := a+x-L*(⌊(a+x)/L⌋ : ℤ)

theorem fold_meas (L a : ℝ) : Measurable (fold L a) := by
  have hi : Measurable (fun x : ℝ => (↑⌊(a+x)/L⌋:ℝ)) :=
    (measurable_of_countable (fun k : ℤ => (k:ℝ))).comp
      ((measurable_const.add measurable_id).div_const L).floor
  exact (measurable_const.add measurable_id).sub (measurable_const.mul hi)

theorem fold_mem {L : ℝ} (h : 0 < L) (a x : ℝ) : fold L a x ∈ Ico 0 L := by
  have hl := (le_div_iff₀ h).mp (Int.floor_le ((a+x)/L))
  have hu := (div_lt_iff₀ h).mp (Int.lt_floor_add_one ((a+x)/L))
  unfold fold
  constructor <;> linarith

theorem fold_inside {L a x : ℝ} (h : 0 < L) (hl : 0 ≤ a+x) (hr : a+x < L) :
    fold L a x = a+x := by
  have hh : ⌊(a+x)/L⌋ = 0 := Int.floor_eq_zero_iff.mpr
    ⟨div_nonneg hl h.le, (div_lt_iff₀ h).mpr (by linarith)⟩
  simp [fold,hh]

theorem fold_comp {L : ℝ} (h : 0 < L) (a b x : ℝ) :
    fold L a (fold L b x) = fold L (a+b) x := by
  have hf : (a + fold L b x)/L = ((a+b)+x)/L - (⌊(b+x)/L⌋ : ℤ) := by
    unfold fold
    field_simp
    ring
  rw [fold, hf, Int.floor_sub_intCast, Int.cast_sub]
  unfold fold
  ring

theorem fold_base {L : ℝ} (h : 0 < L) (a x : ℝ) :
    fold L (fold L a 0) x = fold L a x := by
  have hs (p q : ℝ) : fold L p q = fold L q p := by unfold fold; rw [add_comm p q]
  rw [hs (fold L a 0) x, fold_comp h, hs a x]
  unfold fold
  rw [add_zero]

theorem fold_second {L a x : ℝ} (h : 0 < L) (hl : L ≤ a+x) (hr : a+x < 2*L) :
    fold L a x = a-L+x := by
  have hh : ⌊(a+x)/L⌋ = 1 := by
    apply Int.floor_eq_iff.mpr
    rw [Int.cast_one]
    exact ⟨(le_div_iff₀ h).mpr (by linarith), (div_lt_iff₀ h).mpr (by linarith)⟩
  rw [fold,hh,Int.cast_one]
  ring

theorem translate_segment (l r b : ℝ) :
    (volume.restrict (Ico l r)).map (fun x => b+x) = volume.restrict (Ico (b+l) (b+r)) := by
  have h := Measure.restrict_map (μ := (volume : Measure ℝ)) (measurable_const_add b)
    (measurableSet_Ico (a := b+l) (b := b+r))
  rw [map_add_left_eq_self, preimage_const_add_Ico, add_sub_cancel_left, add_sub_cancel_left] at h
  exact h.symm

theorem band_split {l s r : ℝ} (h : l ≤ s) (h' : s ≤ r) :
    volume.restrict (Ico l r) = volume.restrict (Ico l s) + volume.restrict (Ico s r) := by
  rw [← Measure.restrict_union Ico_disjoint_Ico_same measurableSet_Ico,
    Ico_union_Ico_eq_Ico h h']

theorem fold_preserves_small {L b : ℝ} (h : 0 < L) (hb : b ∈ Ico 0 L) :
    (volume.restrict (Ico 0 L)).map (fold L b) = volume.restrict (Ico 0 L) := by
  have h₁ : (volume.restrict (Ico 0 (L-b))).map (fold L b) =
      volume.restrict (Ico b L) := by
    have he : (volume.restrict (Ico 0 (L-b))).map (fold L b) =
        (volume.restrict (Ico 0 (L-b))).map (fun x => b+x) := by
      apply Measure.map_congr
      filter_upwards [ae_restrict_mem (μ := (volume : Measure ℝ))
        (measurableSet_Ico (a := 0) (b := L-b))] with x hx
      exact fold_inside h (add_nonneg hb.1 hx.1) (by linarith [hx.2])
    rw [he,translate_segment,add_zero,show b+(L-b) = L by ring]
  have h₂ : (volume.restrict (Ico (L-b) L)).map (fold L b) =
      volume.restrict (Ico 0 b) := by
    have he : (volume.restrict (Ico (L-b) L)).map (fold L b) =
        (volume.restrict (Ico (L-b) L)).map (fun x => b-L+x) := by
      apply Measure.map_congr
      filter_upwards [ae_restrict_mem (μ := (volume : Measure ℝ))
        (measurableSet_Ico (a := L-b) (b := L))] with x hx
      exact fold_second h (by linarith [hx.1]) (by linarith [hx.2,hb.2])
    rw [he,translate_segment,show b-L+(L-b)=0 by ring,sub_add_cancel]
  calc
    _ = (volume.restrict (Ico 0 (L-b)) + volume.restrict (Ico (L-b) L)).map (fold L b) :=
      congrArg (fun μ : Measure ℝ => μ.map (fold L b))
        (band_split (sub_nonneg.mpr hb.2.le) (sub_le_self _ hb.1))
    _ = _ := by
      rw [Measure.map_add _ _ (fold_meas L b),h₁,h₂,add_comm,← band_split hb.1 hb.2.le]

theorem fold_preserves {L : ℝ} (h : 0 < L) (a : ℝ) :
    (volume.restrict (Ico 0 L)).map (fold L a) = volume.restrict (Ico 0 L) := by
  have he : fold L (fold L a 0) = fold L a := funext (fold_base h a)
  rw [← he]
  exact fold_preserves_small h (fold_mem h a 0)

def spin {L : ℝ} (hL : 1 ≤ L) (a : ℝ) (X : Box L) : Box L :=
  let hpos : 0 < L := by linarith
  let h : X.law.μ.map (fold L a) ≤ volume.restrict (Ico 0 L) :=
    (Measure.map_mono X.inside (fold_meas L a)).trans_eq (fold_preserves hpos a)
  ⟨⟨X.law.μ.map (fold L a), Measure.isProbabilityMeasure_map (fold_meas L a).aemeasurable,
    ⟨fun x => le_antisymm (((le_trans h Measure.restrict_le_self : _ ≤ (volume : Measure ℝ))
      {x}).trans_eq (measure_singleton x)) (zero_le _)⟩⟩, h⟩

def origin {L : ℝ} (hL : 1 ≤ L) : Box L :=
  ⟨tile 0, tile_fits le_rfl (by linarith)⟩

def arc {L : ℝ} (hL : 1 ≤ L) (a : ℝ) := spin hL a (origin hL)

theorem spin_comp {L : ℝ} (hL : 1 ≤ L) (a b : ℝ) (X : Box L) :
    (spin hL a (spin hL b X)).law = (spin hL (a+b) X).law := by
  apply eq_law
  change (X.law.μ.map (fold L b)).map (fold L a) = X.law.μ.map (fold L (a+b))
  rw [Measure.map_map (fold_meas L a) (fold_meas L b)]
  exact Measure.map_congr (Eventually.of_forall (fold_comp (by linarith) a b))

theorem spin_zero {L : ℝ} (hL : 1 ≤ L) (X : Box L) : (spin hL 0 X).law = X.law := by
  apply eq_law
  change X.law.μ.map (fold L 0) = X.law.μ
  refine (Measure.map_congr (g := id) ?_).trans Measure.map_id
  filter_upwards [fits_ae X.inside] with x hx
  simpa only [zero_add,id_eq] using fold_inside (L := L) (a := 0) (x := x)
    (by linarith) (by simpa using hx.1) (by simpa using hx.2)

theorem spin_back {L : ℝ} (hL : 1 ≤ L) (a : ℝ) (X : Box L) :
    (spin hL a (spin hL (-a) X)).law = X.law := by
  rw [spin_comp,add_neg_cancel,spin_zero]

theorem arc_segment {L c : ℝ} (hL : 1 ≤ L) (hc : 0 ≤ c) (hc' : c+1 ≤ L) :
    (arc hL c).law = tile c := by
  apply eq_law
  change (volume.restrict (Ico (0:ℝ) (0+1))).map (fold L c) =
    volume.restrict (Ico c (c+1))
  rw [zero_add]
  have he : (volume.restrict (Ico (0:ℝ) 1)).map (fold L c) =
      (volume.restrict (Ico (0:ℝ) 1)).map (fun x => c+x) := by
    apply Measure.map_congr
    filter_upwards [ae_restrict_mem (μ := (volume : Measure ℝ))
      (measurableSet_Ico (a := (0:ℝ)) (b := 1))] with x hx
    exact fold_inside (by linarith) (add_nonneg hc hx.1) (by linarith [hx.2])
  rw [he,translate_segment,add_zero]


theorem rotated_value {L x : ℝ} (hL : 1 ≤ L) (a : ℝ) (hx : x ∈ Ico 0 L) :
    fold L a x = if x < L - fold L a 0 then fold L a 0 + x else fold L a 0 - L + x := by
  have hp : 0 < L := by linarith
  have hb := fold_mem hp a 0
  rw [← fold_base hp a x]
  split
  · exact fold_inside hp (add_nonneg hb.1 hx.1) (by linarith)
  · exact fold_second hp (by linarith) (by linarith [hb.2,hx.2])

theorem spin_point {L x y : ℝ} (hL : 1 ≤ L) (a : ℝ)
    (hx : x ∈ Ico 0 L) (hy : y ∈ Ico 0 L) :
    (if fold L a y < fold L a x then (1:ℝ) else 0) =
      (if y < x then (1:ℝ) else 0) + (if x < L - fold L a 0 then 1 else 0)
       - (if y < L - fold L a 0 then 1 else 0) := by
  rw [rotated_value hL a hx,rotated_value hL a hy]
  obtain ⟨hx0,hx1⟩ := hx
  obtain ⟨hy0,hy1⟩ := hy
  split_ifs <;> linarith

theorem spin_cost {L : ℝ} (hL : 1 ≤ L) (a : ℝ) (X Y : Box L) :
    inv (spin hL a X).law (spin hL a Y).law =
    inv X.law Y.law + F X.law (L - fold L a 0) - F Y.law (L - fold L a 0) := by
  let θ := L - fold L a 0
  let f := (Iio θ).indicator (fun _ => (1:ℝ))
  let A := (Prod.map (fold L a) (fold L a)) ⁻¹' bad
  have hm := fold_meas L a
  have hA : MeasurableSet A := (hm.prodMap hm) bad_meas
  have hrep : inv (spin hL a X).law (spin hL a Y).law =
      ∫ p, A.indicator (fun _ => (1:ℝ)) p ∂X.law.μ.prod Y.law.μ := by
    rw [integral_indicator_const _ hA,smul_eq_mul,mul_one]
    change ((X.law.μ.map (fold L a)).prod (Y.law.μ.map (fold L a))).real bad = _
    rw [Measure.map_prod_map _ _ hm hm, measureReal_def, Measure.map_apply (hm.prodMap hm) bad_meas]
    rfl
  have hmem : ∀ᵐ p ∂X.law.μ.prod Y.law.μ, p ∈ Ico (0:ℝ) L ×ˢ Ico (0:ℝ) L := by
    apply (Measure.ae_prod_mem_iff_ae_ae_mem (measurableSet_Ico.prod measurableSet_Ico)).mpr
    filter_upwards [fits_ae X.inside] with x hx
    filter_upwards [fits_ae Y.inside] with y hy
    exact ⟨hx,hy⟩
  have hpt : A.indicator (fun _ => (1:ℝ)) =ᵐ[X.law.μ.prod Y.law.μ]
      fun p => bad.indicator (fun _ => (1:ℝ)) p + f p.1 - f p.2 := by
    filter_upwards [hmem] with p hp
    simpa [indicator,A,bad,f,θ] using spin_point hL a (x := p.1) (y := p.2) hp.1 hp.2
  have hbad : Integrable (bad.indicator (fun _ => (1:ℝ))) (X.law.μ.prod Y.law.μ) :=
    (integrable_const _).indicator bad_meas
  have hf (W : Law) : Integrable f W.μ := (integrable_const _).indicator measurableSet_Iio
  have hfx := (hf X.law).comp_fst Y.law.μ
  have hfy := (hf Y.law).comp_snd X.law.μ
  rw [hrep, integral_congr_ae hpt, integral_sub (hbad.add'' hfx) hfy, integral_add hbad hfx,
    integral_fun_fst f, integral_fun_snd f, probReal_univ, probReal_univ, one_smul, one_smul]
  unfold f
  rw [integral_indicator_const _ bad_meas, integral_indicator_const _ measurableSet_Iio,
    integral_indicator_const _ measurableSet_Iio]
  simp only [smul_eq_mul,mul_one]
  rfl

theorem spin_two {L : ℝ} (hL : 1 ≤ L) (a : ℝ) (W X Y : Box L) :
    inv (spin hL a W).law (spin hL a X).law + inv (spin hL a X).law (spin hL a Y).law =
    inv W.law X.law + inv X.law Y.law + F W.law (L-fold L a 0) - F Y.law (L-fold L a 0) := by
  rw [spin_cost,spin_cost]
  ring

theorem pack_after {L : ℝ} (hL : 1 ≤ L) (a : ℝ) (X Y : Box L) :
    ∃ c : ℝ, 0 ≤ c ∧ c ≤ 1 ∧ c+1 ≤ L ∧
      inv (arc hL a).law (arc hL (a+c)).law + inv (arc hL (a+c)).law Y.law ≤
        inv (arc hL a).law X.law + inv X.law Y.law := by
  let U := spin hL (-a) X
  let V := spin hL (-a) Y
  obtain ⟨c,hc,hc1,hcL,he⟩ := pack_at_zero hL U V
  refine ⟨c,hc,hc1,hcL,?_⟩
  rw [← arc_segment hL hc hcL] at he
  have hstep :
      inv (spin hL a (origin hL)).law (spin hL a (arc hL c)).law +
        inv (spin hL a (arc hL c)).law (spin hL a V).law ≤
      inv (spin hL a (origin hL)).law (spin hL a U).law +
        inv (spin hL a U).law (spin hL a V).law := by
    rw [spin_two,spin_two]
    exact sub_le_sub (add_le_add he le_rfl) le_rfl
  unfold U V arc at hstep
  rw [spin_back,spin_back,spin_comp] at hstep
  exact hstep


theorem pack_before {L : ℝ} (hL : 1 ≤ L) (b : ℝ) (X Y : Box L) :
    ∃ c : ℝ, 0 ≤ c ∧ c ≤ 1 ∧ c+1 ≤ L ∧
      inv Y.law (arc hL (b-c)).law + inv (arc hL (b-c)).law (arc hL b).law ≤
        inv Y.law X.law + inv X.law (arc hL b).law := by
  let a := b-(L-1)
  let U := spin hL (-a) X
  let V := spin hL (-a) Y
  obtain ⟨c,hc,hc1,hcL,he⟩ := pack_at_end hL U V
  refine ⟨c,hc,hc1,hcL,?_⟩
  rw [← arc_segment (c := L-1-c) hL (by linarith) (by linarith),
      ← arc_segment (c := L-1) hL (by linarith) (by linarith)] at he
  have hstep :
      inv (spin hL a V).law (spin hL a (arc hL (L-1-c))).law +
        inv (spin hL a (arc hL (L-1-c))).law (spin hL a (arc hL (L-1))).law ≤
      inv (spin hL a V).law (spin hL a U).law +
        inv (spin hL a U).law (spin hL a (arc hL (L-1))).law := by
    rw [spin_two,spin_two]
    exact sub_le_sub (add_le_add he le_rfl) le_rfl
  unfold U V arc at hstep
  rw [spin_back,spin_back,spin_comp,spin_comp,
    show a+(L-1-c)=b-c by unfold a; ring,show a+(L-1)=b by unfold a; ring] at hstep
  exact hstep


def path (Q : ℕ → Law) (m : ℕ) : ℝ := ∑ i ∈ Finset.range m, inv (Q i) (Q (i+1))

theorem path_succ (Q : ℕ → Law) (m : ℕ) :
    path Q (m+1) = path Q m + inv (Q m) (Q (m+1)) :=
  Finset.sum_range_succ _ _

theorem path_eq {Q Z : ℕ → Law} {m : ℕ} (he : ∀ i ≤ m, Q i = Z i) :
    path Q m = path Z m := by
  apply Finset.sum_congr rfl
  intro i hi
  have h := Finset.mem_range.mp hi
  rw [he i h.le, he (i+1) h]

theorem prolong {Q Z : ℕ → Law} {b m : ℕ} (hb : b ≤ m)
    (he : ∀ i, b ≤ i → Q i = Z i) (hh : path Q b ≤ path Z b) :
    path Q m ≤ path Z m := by
  induction m, hb using Nat.le_induction with
  | base => exact hh
  | succ m hm ih =>
    rw [path_succ, path_succ Z, he m hm,he (m+1) (Nat.le_succ_of_le hm)]
    exact add_le_add ih le_rfl

theorem one_change {Q Z : ℕ → Law} {t m : ℕ} (ht : t+2 ≤ m)
    (he : ∀ i, i ≠ t+1 → Z i = Q i)
    (hc : inv (Q t) (Z (t+1)) + inv (Z (t+1)) (Q (t+2)) ≤
      inv (Q t) (Q (t+1)) + inv (Q (t+1)) (Q (t+2))) :
    path Z m ≤ path Q m := by
  apply prolong ht (fun i hi => he i (by omega))
  have h0 : path Z t = path Q t := path_eq fun i hi => he i (by omega)
  rw [path_succ Z (t+1),path_succ Q (t+1),path_succ Z t,path_succ Q t,h0,
    he t (by omega), he (t+2) (by omega), add_assoc,add_assoc (path Q t) (inv (Q t) (Q (t+1)))]
  exact add_le_add le_rfl hc

theorem seed {L : ℝ} (hL : 1 ≤ L) (m : ℕ) (hp : ∀ i ≤ m+1, fits L (P i)) :
    ∃ Q : ℕ → Law, (∀ i ≤ m+1, fits L (Q i)) ∧ Q 0 = (arc hL 0).law ∧
      Q (m+1) = (arc hL (L-1)).law ∧ path Q (m+1) ≤ path P (m+1) := by
  let W (i : ℕ) := if i = 0 then tile 0 else P i
  have he (i : ℕ) (hi : 1 ≤ i) : W i = P i := if_neg (by omega)
  have hW : path W (m+1) ≤ path P (m+1) := by
    apply prolong (show 1 ≤ m+1 by omega) he
    simpa [path,W] using left_end (hp 0 (by omega)) (P 1)
  have hw (i : ℕ) (hi : i ≤ m+1) : fits L (W i) := by
    by_cases hz : i = 0
    · simpa [W,hz] using (tile_fits (L := L) (c := 0) le_rfl (by linarith))
    rw [he i (by omega)]
    exact hp i hi
  let Q (i : ℕ) := if i = m+1 then tile (L-1) else W i
  have hQ (i : ℕ) (hi : i ≤ m) : Q i = W i := if_neg (by omega)
  have ht : Q (m+1) = tile (L-1) := if_pos rfl
  refine ⟨Q,?_,?_,?_,?_⟩
  · intro i hi
    rcases (Nat.le_or_eq_of_le_succ hi) with h | h
    · rw [hQ i h]
      exact hw i hi
    · rw [h,ht]
      exact tile_fits (by linarith) (by linarith)
  · rw [hQ 0 (Nat.zero_le _),arc_segment hL le_rfl (by linarith)]
    exact if_pos rfl
  · rw [ht, arc_segment hL (by linarith) (by linarith)]
  · apply le_trans _ hW
    rw [path_succ,path_succ W, path_eq hQ,hQ m le_rfl,ht]
    exact add_le_add le_rfl (right_end (hw (m+1) le_rfl) (W m))

def gap (a : ℕ → ℝ) (i : ℕ) := a i + 1 - a (i+1)
def regular (L : ℝ) (a : ℕ → ℝ) (i : ℕ) := gap a i ∈ Icc (max 0 (2-L)) 1

theorem sweep {L : ℝ} (hL : 1 ≤ L) (m : ℕ) (hp : ∀ i ≤ m+1, fits L (P i))
    (t : ℕ) (ht : t ≤ m) :
    ∃ (Q : ℕ → Law) (a : ℕ → ℝ), (∀ i ≤ m+1, fits L (Q i)) ∧ a 0 = 0 ∧
      (∀ i ≤ t, Q i = (arc hL (a i)).law) ∧ Q (m+1) = (arc hL (L-1)).law ∧
      (∀ i < t, regular L a i) ∧ path Q (m+1) ≤ path P (m+1) := by
  induction t with
  | zero =>
    obtain ⟨Q,hq,h0,hend,hcost⟩ := seed P hL m hp
    exact ⟨Q,fun _ => 0,hq,rfl,fun i hi => by rw [Nat.eq_zero_of_le_zero hi]; exact h0,
      hend,fun i hi => False.elim (Nat.not_lt_zero i hi),hcost⟩
  | succ t ih =>
    obtain ⟨Q,a,hq,h0,hA,hend,hreg,hcost⟩ := ih (by omega)
    obtain ⟨c,hc,hc1,hcL,hstep⟩ := pack_after hL (a t)
      ⟨Q (t+1),hq (t+1) (by omega)⟩ ⟨Q (t+2),hq (t+2) (by omega)⟩
    let Z (i : ℕ) := if i = t+1 then (arc hL (a t+c)).law else Q i
    let b (i : ℕ) := if i = t+1 then a t+c else a i
    have hz (i : ℕ) (hi : i ≠ t+1) : Z i = Q i := if_neg hi
    have hb (i : ℕ) (hi : i ≤ t) : b i = a i := if_neg (by omega)
    have hnew : Z (t+1) = (arc hL (a t+c)).law := if_pos rfl
    have bn : b (t+1) = a t+c := if_pos rfl
    refine ⟨Z,b,?_,(hb 0 (by omega)).trans h0,?_,(hz _ (by omega)).trans hend,?_,?_⟩
    · intro i hi
      by_cases h : i = t+1
      · rw [h,hnew]
        exact (arc hL _).inside
      · rw [hz i h]
        exact hq i hi
    · intro i hi
      rcases Nat.le_or_eq_of_le_succ hi with h | h
      · rw [hz i (by omega),hb i h,hA i h]
      · rw [h,hnew,bn]
    · intro i hi
      by_cases h : i = t
      · unfold regular gap
        rw [h,hb t le_rfl,bn]
        exact ⟨max_le (by linarith) (by linarith),by linarith⟩
      · unfold regular gap
        rw [hb i (by omega),hb (i+1) (by omega)]
        exact hreg i (by omega)
    · apply le_trans _ hcost
      apply one_change (t := t) (by omega) hz
      rw [hnew,hA t le_rfl]
      exact hstep

theorem sweep_complete {L : ℝ} (hL : 1 ≤ L) (m : ℕ) (hp : ∀ i ≤ m+1, fits L (P i)) :
    ∃ a : ℕ → ℝ, a 0 = 0 ∧ a (m+1) = L-1 ∧ (∀ i < m, regular L a i) ∧
      path (fun i => (arc hL (a i)).law) (m+1) ≤ path P (m+1) := by
  obtain ⟨Q,a,_,h0,hA,hend,hreg,hcost⟩ := sweep P hL m hp m le_rfl
  let b (i : ℕ) := if i = m+1 then L-1 else a i
  have hb (i : ℕ) (hi : i ≤ m) : b i = a i := if_neg (by omega)
  have bn : b (m+1) = L-1 := if_pos rfl
  refine ⟨b,(hb 0 (Nat.zero_le _)).trans h0,bn,?_,?_⟩
  · intro i hi
    unfold regular gap
    rw [hb i hi.le,hb (i+1) hi]
    exact hreg i hi
  · apply le_trans _ hcost
    apply le_of_eq
    apply path_eq
    intro i hi
    rcases Nat.le_or_eq_of_le_succ hi with h | h
    · rw [hb i h,hA i h]
    · rw [h,bn,hend]


theorem sweep_any {L : ℝ} (hL : 1 ≤ L) (m : ℕ) (hp : ∀ i ≤ m+1, fits L (P i))
    (k : ℕ) (hk : k ≤ m) :
    ∃ a : ℕ → ℝ, a 0 = 0 ∧ a (m+1) = L-1 ∧
      (∀ i ≤ m, i ≠ k → regular L a i) ∧
      path (fun i => (arc hL (a i)).law) (m+1) ≤ path P (m+1) := by
  induction hk using Nat.decreasingInduction with
  | self =>
    obtain ⟨a,h0,hend,hreg,hcost⟩ := sweep_complete P hL m hp
    exact ⟨a,h0,hend,fun i hi h => hreg i (lt_of_le_of_ne hi h),hcost⟩
  | of_succ t ht ih =>
    obtain ⟨a,h0,hend,hreg,hcost⟩ := ih
    obtain ⟨c,hc,hc1,hcL,hstep⟩ := pack_before hL (a (t+2))
      (arc hL (a (t+1))) (arc hL (a t))
    let b (i : ℕ) := if i = t+1 then a (t+2)-c else a i
    have hb (i : ℕ) (hi : i ≠ t+1) : b i = a i := if_neg hi
    have bn : b (t+1) = a (t+2) - c := if_pos rfl
    refine ⟨b,(hb 0 (by omega)).trans h0,(hb (m+1) (by omega)).trans hend,?_,?_⟩
    · intro i hi hne
      by_cases h : i = t+1
      · unfold regular gap
        rw [h,bn,hb (t+2) (by omega)]
        exact ⟨max_le (by linarith) (by linarith),by linarith⟩
      · unfold regular gap
        rw [hb i h,hb (i+1) (by omega)]
        exact hreg i hi h
    · apply le_trans _ hcost
      apply one_change (t := t) (by omega)
      · intro i hi
        rw [hb i hi]
      · rw [bn]
        exact hstep


def unitLaw : Measure ℝ := volume.restrict (Ico 0 1)

theorem unit_prob : IsProbabilityMeasure unitLaw :=
  ⟨by rw [unitLaw, Measure.restrict_apply_univ, Real.volume_Ico]; simp⟩

attribute [local instance] unit_prob

def packedPair (L a b : ℝ) : ℝ :=
  (unitLaw.prod unitLaw).real {p : ℝ × ℝ | fold L b p.2 < fold L a p.1}

def packedEnergy (n : ℕ) (L : ℝ) (a : ℕ → ℝ) : ℝ :=
  ∑ i ∈ Finset.range (n-1), packedPair L (a i) (a (i+1))

theorem arc_inv {L : ℝ} (hL : 1 ≤ L) (a b : ℝ) :
    inv (arc hL a).law (arc hL b).law = packedPair L a b := by
  change (((tile 0).μ.map (fold L a)).prod ((tile 0).μ.map (fold L b))).real bad = _
  have h0 : (tile 0).μ = unitLaw := by
    change volume.restrict (Ico (0:ℝ) (0+1)) = _
    rw [zero_add]
    rfl
  rw [h0, Measure.map_prod_map _ _ (fold_meas L a) (fold_meas L b),measureReal_def,
    Measure.map_apply ((fold_meas L a).prodMap (fold_meas L b)) bad_meas]
  rfl

theorem arc_energy {L : ℝ} (hL : 1 ≤ L) (n : ℕ) (a : ℕ → ℝ) :
    energy (fun i => (arc hL (a i)).law) n = packedEnergy n L a :=
  Finset.sum_congr rfl fun i _ => arc_inv hL (a i) (a (i+1))

theorem pack_bounded {n k : ℕ} {L : ℝ} (hL : 1 ≤ L) (hk : k < n-1)
    (hp : ∀ i < n, fits L (P i)) :
    ∃ a : ℕ → ℝ, a 0 = 0 ∧ a (n-1) = L-1 ∧
      (∀ i ∈ (Finset.range (n-1)).erase k, a i + 1 - a (i+1) ∈ Icc (max 0 (2-L)) 1) ∧
      packedEnergy n L a ≤ energy P n := by
  have hn : n-1 = n-2+1 := by omega
  obtain ⟨a,h0,hend,hreg,hcost⟩ := sweep_any P hL (n-2) (fun i hi => hp i (by omega)) k (by omega)
  refine ⟨a,h0,by rw [hn,hend],?_,?_⟩
  · intro i hi
    obtain ⟨hne,hlt⟩ := Finset.mem_erase.mp hi
    have h := Finset.mem_range.mp hlt
    exact hreg i (by omega) hne
  · rw [← arc_energy hL]
    change path (fun i => (arc hL (a i)).law) (n-1) ≤ path P (n-1)
    rw [hn]
    exact hcost


theorem to_packed {n : ℕ} (hn : 2 ≤ n) :
    IsGreatest (score P n '' {c | legal n ⊤ c}) (T P n) ∧
    T P n ∈ Icc (1:ℝ) (n:ℝ) ∧
    ∀ k < n-1, ∃ a : ℕ → ℝ, a 0 = 0 ∧ a (n-1) = T P n-1 ∧
      (∀ i ∈ (Finset.range (n-1)).erase k,
        a i + 1 - a (i+1) ∈ Icc (max 0 (2-T P n)) 1) ∧
      packedEnergy n (T P n) a ≤ energy P n := by
  obtain ⟨hmax,hT,hfit,hE⟩ := dp_compression P (show 1 ≤ n by omega)
  refine ⟨hmax,hT,?_⟩
  intro k hk
  obtain ⟨a,h0,hend,hreg,hcost⟩ := pack_bounded (image P) hT.1 hk hfit
  exact ⟨a,h0,hend,hreg,hcost.trans hE⟩


/-- Objective for an arbitrary family of Borel measures. Only its first n entries are used. -/
def cutScore (μ : ℕ → Measure ℝ) (n : ℕ) (c : ℕ → EReal) : ℝ :=
  ∑ i ∈ Finset.range n, (μ i).real {x : ℝ | c i ≤ (x:EReal) ∧ (x:EReal) < c (i+1)}

def adjacentEnergy (μ : ℕ → Measure ℝ) (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.range (n-1), ((μ i).prod (μ (i+1))).real {p : ℝ × ℝ | p.2 < p.1}

/-- Real-line input, including unbounded and singular laws. The free edge is zero-based. -/
theorem measures_to_packed (μ : ℕ → Measure ℝ) {n : ℕ} (hn : 2 ≤ n)
    (hp : ∀ i < n, IsProbabilityMeasure (μ i))
    (ha : ∀ i < n, NoAtoms (μ i)) :
    ∃ L ∈ Icc (1:ℝ) (n:ℝ), IsGreatest (cutScore μ n '' {c | legal n ⊤ c}) L ∧
    ∀ k < n-1, ∃ a : ℕ → ℝ, a 0 = 0 ∧ a (n-1) = L-1 ∧
      (∀ i ∈ (Finset.range (n-1)).erase k,
        a i + 1 - a (i+1) ∈ Icc (max 0 (2-L)) 1) ∧
      packedEnergy n L a ≤ adjacentEnergy μ n := by
  let Q : ℕ → Law := fun i => if hi : i < n then ⟨μ i,hp i hi,ha i hi⟩ else tile 0
  have hm (i : ℕ) (hi : i < n) : (Q i).μ = μ i := by simp only [Q,dif_pos hi]
  have hs : cutScore μ n = score Q n := by
    funext c
    unfold cutScore score
    refine Finset.sum_congr rfl ?_
    intro i hi
    simp only [hm i (Finset.mem_range.mp hi),piece]
  have he : adjacentEnergy μ n = energy Q n := by
    unfold adjacentEnergy energy inv
    refine Finset.sum_congr rfl ?_
    intro i hi
    have h := Finset.mem_range.mp hi
    simp only [hm i (by omega),hm (i+1) (by omega),bad]
  obtain ⟨hg,hL,hpack⟩ := to_packed Q hn
  rw [hs,he]
  exact ⟨T Q n,hL,hg,hpack⟩

#check T_greatest
#check coord_map_le
#check image_inversion
#check dp_compression
#check sweep_any
#check arc_inv
#check pack_bounded
#check to_packed
#check measures_to_packed
#print axioms lower_meas
#print axioms lower_mono
#print axioms coe_ae_ne
#print axioms mass_bot
#print axioms mass_top
#print axioms mass_mono
#print axioms piece_mass
#print axioms mass_cont
#print axioms running_cont
#print axioms running_spec
#print axioms running_mono
#print axioms G_cont
#print axioms G_step
#print axioms G_attain_step
#print axioms G_spread
#print axioms G_mono
#print axioms G_index
#print axioms G_nonneg
#print axioms cut_upper
#print axioms cut_attain
#print axioms T_greatest
#print axioms T_range
#print axioms coord_meas
#print axioms coord_range
#print axioms coord_pair
#print axioms preimage_mass
#print axioms domination_of_Icc
#print axioms coord_map_le
#print axioms image_fits
#print axioms bad_meas
#print axioms image_inversion
#print axioms dp_compression
#print axioms eq_law
#print axioms tile_fits
#print axioms fits_ae
#print axioms fits_le
#print axioms F_range
#print axioms F_mono
#print axioms F_int
#print axioms F_inc
#print axioms F_outside
#print axioms tile_cdf
#print axioms slice_left
#print axioms slice_right
#print axioms ends_CDF
#print axioms left_end
#print axioms right_end
#print axioms crossing
#print axioms region_compare
#print axioms pack_at_zero
#print axioms inv_compl
#print axioms pack_at_end
#print axioms fold_meas
#print axioms fold_mem
#print axioms fold_inside
#print axioms fold_comp
#print axioms fold_base
#print axioms fold_second
#print axioms translate_segment
#print axioms band_split
#print axioms fold_preserves_small
#print axioms fold_preserves
#print axioms spin_comp
#print axioms spin_zero
#print axioms spin_back
#print axioms arc_segment
#print axioms rotated_value
#print axioms spin_point
#print axioms spin_cost
#print axioms spin_two
#print axioms pack_after
#print axioms pack_before
#print axioms path_succ
#print axioms path_eq
#print axioms prolong
#print axioms one_change
#print axioms seed
#print axioms sweep
#print axioms sweep_complete
#print axioms sweep_any
#print axioms unit_prob
#print axioms arc_inv
#print axioms arc_energy
#print axioms pack_bounded
#print axioms to_packed
#print axioms measures_to_packed
end TrimDP
end

noncomputable section
namespace Branch

/-- Coefficient and distribution function of the sum of two independent unit uniforms. -/
def B (n : ℝ) : ℝ := (n^2 + 2*n - 2)/4
def psi (s : ℝ) : ℝ := if s ≤ 1 then (max 0 s)^2/2 else 1 - (max 0 (2-s))^2/2
def cost (n T S j d : ℝ) : ℝ :=
  S^2/(2*(n-2)) + j-1 + psi d - psi (2-T-d)

theorem psi_small {s : ℝ} (h : s ≤ 0) : psi s = 0 := by
  simp [psi,show s ≤ 1 by linarith, max_eq_left h]

theorem psi_mid {s : ℝ} (h : 0 ≤ s) (h' : s ≤ 1) : psi s = s^2/2 := by
  simp [psi,h',max_eq_right h]

theorem psi_above {s : ℝ} (h : 1 ≤ s) : psi s = 1 - (max 0 (2-s))^2/2 := by
  rcases h.eq_or_lt with rfl|h'
  · norm_num [psi]
  · simp [psi,not_le.mpr h']

theorem psi_big {s : ℝ} (h : 2 ≤ s) : psi s = 1 := by
  rw [psi_above (by linarith), max_eq_left (by linarith : 2-s ≤ 0)]
  norm_num

theorem psi_reflect (s : ℝ) : psi (2-s) = 1 - psi s := by
  rcases le_total s 1 with h|h
  · rw [psi_above (by linarith),show 2-(2-s)=s by ring,psi,if_pos h]
  · rw [psi_above h,psi,if_pos (show 2-s ≤ 1 by linarith)]
    ring

theorem B_min {n : ℝ} (hn : 5 ≤ n) : 2*(n-1) ≤ B n := by
  unfold B
  nlinarith [sq_nonneg (n-5)]

theorem B_pos {n : ℝ} (hn : 5 ≤ n) : 0 < B n := by linarith [B_min hn]

theorem factor {n j : ℝ} (hn : 5 ≤ n) (hj : j = 1 ∨ 2 ≤ j) :
    n^2*(j-1)+2*(n-1) ≤ B n * j^2 := by
  rcases hj with rfl | h
  · linarith [B_min hn]
  · have hh : 0 ≤ B n * (j+2) - n^2 := by
      have hg := mul_le_mul_of_nonneg_left (show 4 ≤ j+2 by linarith) (B_pos hn).le
      unfold B at *
      linarith
    have hid : B n * j^2 - (n^2*(j-1)+2*(n-1)) = (j-2)*(B n*(j+2)-n^2) := by
      unfold B
      ring
    rw [← sub_nonneg, hid]
    exact mul_nonneg (sub_nonneg.mpr h) hh


theorem sum_square {u v m : ℝ} (hm : 0 < m) :
    (u+v)^2/(2*(m+1)) ≤ u^2/(2*m)+v^2/2 := by
  have hm1 : 0 < m+1 := by linarith
  field_simp
  linarith only [sq_nonneg (u-m*v)]

theorem weight_square (n w z k : ℝ) (hw : 0 ≤ w) (hk : 0 < k) :
    (n*w+z)^2 ≤ (n^2*w+k)*(w+z^2/k) := by
  field_simp
  linarith only [mul_nonneg hw (sq_nonneg (n*z-k))]

theorem quadratic {n j R S d : ℝ} (hn : 5 ≤ n) (hj : j = 1 ∨ 2 ≤ j)
    (hr : 0 ≤ R) (he : j*R ≤ n*(j-1)+S+d) :
    R^2 ≤ B n * (S^2/(2*(n-2)) + j-1 + d^2/2) := by
  have hj1 : 1 ≤ j := by rcases hj with h|h <;> linarith
  have hw : 0 ≤ j-1 := by linarith
  have hk : 0 < 2*(n-1) := by linarith
  have h0 : 0 ≤ j*R := mul_nonneg (by linarith) hr
  have hz := sum_square (u := S) (v := d) (show 0 < n-2 by linarith)
  rw [show n-2+1=n-1 by ring] at hz
  have hq : 0 ≤ (j-1)+(S+d)^2/(2*(n-1)) :=
    add_nonneg hw (div_nonneg (sq_nonneg _) hk.le)
  apply le_of_mul_le_mul_left _ (show 0 < j^2 by positivity)
  calc
    _ = (j*R)^2 := (mul_pow _ _ _).symm
    _ ≤ (n*(j-1)+(S+d))^2 := pow_le_pow_left₀ h0 (by linarith only [he]) 2
    _ ≤ (n^2*(j-1)+2*(n-1)) * ((j-1)+(S+d)^2/(2*(n-1))) :=
      weight_square n (j-1) (S+d) _ hw hk
    _ ≤ (B n*j^2)*((j-1)+(S+d)^2/(2*(n-1))) :=
      mul_le_mul_of_nonneg_right (factor hn hj) hq
    _ ≤ (B n*j^2)*(S^2/(2*(n-2))+j-1+d^2/2) :=
      mul_le_mul_of_nonneg_left (by linarith only [hz]) (mul_nonneg (B_pos hn).le (sq_nonneg _))
    _ = _ := by ring

theorem flat {n T S j d : ℝ} (hn : 5 ≤ n) (hT : T ≤ n)
    (hj : j = 0 ∨ 1 ≤ j) (hd : d ≤ T) (he : S = n-j*T-d) :
    (n-T)^2 ≤ B n * (S^2/(2*(n-2)) + j) := by
  have i : j+1 = 1 ∨ 2 ≤ j+1 := by
    rcases hj with h|h
    · left; linarith
    · right; linarith
  have h := quadratic (S := S) (d := 0) hn i (sub_nonneg.mpr hT) (by linarith)
  linarith only [h]

theorem concave_segment {a b c l r x : ℝ}
    (ha : a ≤ 0) (hl : l ≤ x) (hr : x ≤ r)
    (h1 : 0 ≤ a*l^2+b*l+c) (h2 : 0 ≤ a*r^2+b*r+c) :
    0 ≤ a*x^2+b*x+c := by
  rcases (hl.trans hr).eq_or_lt with h|h
  · rw [le_antisymm (hr.trans_eq h.symm) hl]
    exact h1
  apply nonneg_of_mul_nonneg_right _ (sub_pos.mpr h)
  linarith only [mul_nonneg (sub_nonneg.mpr hr) h1,mul_nonneg (sub_nonneg.mpr hl) h2,
    mul_nonneg (neg_nonneg.mpr ha) (mul_nonneg (sub_pos.mpr h).le
      (mul_nonneg (sub_nonneg.mpr hl) (sub_nonneg.mpr hr)))]


/-- The bottom of the completed square when the lower triangle is subtracted. -/
def bottom (n j h : ℝ) : ℝ :=
  ((n-2)+h^2-(n-2*j)*(1-h)^2)/2

theorem neg_identity {n : ℝ} (hn : 5 ≤ n) (j h d : ℝ) :
    let S := n-j*(2-h)-d
    S^2/(2*(n-2)) + j-1 + d^2/2 - (h-d)^2/2 =
      bottom n j h + (S-(n-2)*h)^2/(2*(n-2)) := by
  intro S
  have hm : 0 < n-2 := by linarith
  unfold S bottom
  field_simp
  ring

theorem bottom_large {n : ℝ} (hn : 5 ≤ n) (h : ℝ) :
    (n-2+h)^2 ≤ B n * ((n-2+h^2)/2) := by
  have hz : 0 ≤ (n-2+h^2)/2 := by linarith [sq_nonneg h]
  calc
    _ ≤ 2*(n-1)*((n-2+h^2)/2) := by
      linarith only [mul_nonneg (show 0 ≤ n-2 by linarith) (sq_nonneg (1-h))]
    _ ≤ _ := mul_le_mul_of_nonneg_right (B_min hn) hz

theorem bottom_concave {n j u h : ℝ} (hn : 5 ≤ n) (hlam : 1 ≤ n-2*j)
    (hu : u ≤ h) (hh : h ≤ 1)
    (hbot : (n-2+u)^2 ≤ B n * bottom n j u) :
    (n-2+h)^2 ≤ B n * bottom n j h := by
  let a := B n*(1-(n-2*j))/2-1
  let b := B n*(n-2*j)-2*(n-2)
  let c := B n*((n-2)-(n-2*j))/2-(n-2)^2
  have hid (x : ℝ) : B n*bottom n j x-(n-2+x)^2 = a*x^2+b*x+c := by
    unfold a b c bottom
    ring
  have hu1 : (n-2+1)^2 ≤ B n * bottom n j 1 := by
    rw [show bottom n j 1 = (n-2+(1:ℝ)^2)/2 by unfold bottom; ring]
    exact bottom_large hn 1
  have ha : a ≤ 0 := by
    unfold a
    linarith only [mul_nonpos_of_nonneg_of_nonpos (B_pos hn).le (sub_nonpos.mpr hlam)]
  rw [← sub_nonneg,hid]
  exact concave_segment ha hu hh (by rw [← hid]; exact sub_nonneg.mpr hbot)
    (by rw [← hid]; exact sub_nonneg.mpr hu1)

theorem negative {n j h d : ℝ} (hn : 5 ≤ n) (hj : j = 1 ∨ 2 ≤ j)
    (hlam : n-2*j ≤ 0 ∨ 1 ≤ n-2*j) (hh0 : 0 ≤ h) (hh1 : h ≤ 1) (hd : d ≤ h) :
    (n-2+h)^2 ≤ B n * (bottom n j h + (n-j*(2-h)-d-(n-2)*h)^2/(2*(n-2))) := by
  have hp := B_pos hn
  have hm : 0 < 2*(n-2) := by linarith
  have hsq : 0 ≤ (n-j*(2-h)-d-(n-2)*h)^2/(2*(n-2)) :=
    div_nonneg (sq_nonneg _) hm.le
  have top (z : ℝ) (hz : 0 ≤ z) :
      (n-2+z)^2 ≤ B n * (bottom n j z + (n-j*(2-z)-z-(n-2)*z)^2/(2*(n-2))) := by
    have hi := neg_identity hn j z z
    dsimp only at hi
    rw [← hi,sub_self,zero_pow (by decide : (2:ℕ) ≠ 0),zero_div,sub_zero]
    exact quadratic hn hj (by linarith) (by linarith)
  rcases hlam with hneg|hpos
  · apply le_trans (bottom_large hn h)
    apply mul_le_mul_of_nonneg_left _ hp.le
    unfold bottom
    linarith only [hsq,mul_nonpos_of_nonpos_of_nonneg hneg (sq_nonneg (1-h))]
  have hj1 : 1 ≤ j := by rcases hj with hj'|hj' <;> linarith
  have hn1 : 0 < n-j-1 := by linarith
  let u := (n-2*j)/(n-j-1)
  have hu : u*(n-j-1) = n-2*j := div_mul_cancel₀ _ hn1.ne'
  have hu0 : 0 ≤ u := div_nonneg (by linarith) hn1.le
  rcases le_total h u with hlu | hul
  · have hls : 0 ≤ n-j*(2-h)-h-(n-2)*h := by
      linarith only [hu,mul_le_mul_of_nonneg_right hlu hn1.le]
    apply le_trans (top h hh0)
    exact mul_le_mul_of_nonneg_left
      (add_le_add le_rfl (div_le_div_of_nonneg_right
        (pow_le_pow_left₀ hls (by linarith only [hd]) 2) hm.le)) hp.le
  · have hbot := top u hu0
    have hz : n-j*(2-u)-u-(n-2)*u = 0 := by linarith only [hu]
    rw [hz,zero_pow (by decide : (2:ℕ) ≠ 0),zero_div,add_zero] at hbot
    exact (bottom_concave hn hpos hul hh1 hbot).trans
      (mul_le_mul_of_nonneg_left (le_add_of_nonneg_right hsq) hp.le)

theorem low {n j T d : ℝ} (hn : 5 ≤ n) (hj : j = 1 ∨ 2 ≤ j)
    (hlam : n-2*j ≤ 0 ∨ 1 ≤ n-2*j) (hT : 1 ≤ T) (hd : 0 ≤ d) (hdh : d ≤ 2-T) :
    (n-T)^2 ≤ B n * cost n T (n-j*T-d) j d := by
  have hI := neg_identity hn j (2-T) d
  dsimp only at hI
  rw [show 2-(2-T) = T by ring] at hI
  rw [cost,psi_mid hd (by linarith),psi_mid (by linarith : 0 ≤ 2-T-d) (by linarith),hI]
  have h := negative hn hj hlam (show 0 ≤ 2-T by linarith) (by linarith) hdh
  rwa [show 2-(2-T) = T by ring, show n-2+(2-T) = n-T by ring] at h


theorem small {n T j d : ℝ} (hn : 5 ≤ n) (hTn : T ≤ n)
    (hj : j = 1 ∨ 2 ≤ j) (hd : 0 ≤ d) (hd1 : d ≤ 1) (hdd : 2-T ≤ d) :
    (n-T)^2 ≤ B n * cost n T (n-j*T-d) j d := by
  rw [cost,psi_mid hd hd1,psi_small (by linarith : 2-T-d ≤ 0),sub_zero]
  exact quadratic hn hj (sub_nonneg.mpr hTn) (by linarith)

theorem high {n T j d : ℝ} (hn : 5 ≤ n) (hTn : T ≤ n)
    (hj : j = 0 ∨ 1 ≤ j) (hd : 2 ≤ d) (hdt : d ≤ T) :
    (n-T)^2 ≤ B n * cost n T (n-j*T-d) j d := by
  rw [cost,psi_big hd,psi_small (by linarith : 2-T-d ≤ 0),sub_zero,sub_add_cancel]
  exact flat hn hTn hj hdt rfl

theorem join (n T j : ℝ) (ht : 1 ≤ T) :
    cost n T (n-j*T-T) j T = cost n T (n-(j+1)*T-0) (j+1) 0 := by
  unfold cost
  rw [psi_small (by linarith : 2-T-T ≤ 0),psi_small (show (0:ℝ) ≤ 0 from le_rfl),
      sub_zero (2-T),psi_reflect T,show n-j*T-T = n-(j+1)*T-0 by ring]
  ring

theorem middle {n T j d : ℝ} (hn : 5 ≤ n) (hT : 1 ≤ T) (hTn : T ≤ n)
    (hj : j = 1 ∨ 2 ≤ j) (hl : n-2*(j+1) ≤ 0 ∨ 1 ≤ n-2*(j+1))
    (hd : 1 ≤ d) (hd2 : d ≤ 2) (hdt : d ≤ T) :
    (n-T)^2 ≤ B n * cost n T (n-j*T-d) j d := by
  let a := B n * (1-(n-2))
  let b := B n * (4*(n-2)-2*(n-j*T))
  let c := B n * ((n-j*T)^2+2*(n-2)*(j-2)) - 2*(n-2)*(n-T)^2
  have hm : 0 < 2*(n-2) := by linarith
  have hid (x : ℝ) (hx : 1 ≤ x) (hx2 : x ≤ 2) :
      (n-T)^2 ≤ B n * cost n T (n-j*T-x) j x ↔ 0 ≤ a*x^2+b*x+c := by
    have hp : 0 < n-2 := by linarith
    have eq : 2*(n-2)*(B n*cost n T (n-j*T-x) j x-(n-T)^2) = a*x^2+b*x+c := by
      rw [cost,psi_small (by linarith : 2-T-x ≤ 0),psi_above hx,
        max_eq_right (sub_nonneg.mpr hx2)]
      unfold a b c
      field_simp
      ring
    rw [← eq, mul_nonneg_iff_of_pos_left hm, sub_nonneg]
  have hj1 : 1 ≤ j := by rcases hj with h|h <;> linarith
  have ha : a ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (B_pos hn).le (by linarith)
  apply (hid d hd hd2).mpr
  apply concave_segment (r := min 2 T) ha hd (le_min hd2 hdt)
  · apply (hid 1 le_rfl (by norm_num)).mp
    exact small hn hTn hj (by norm_num) le_rfl (by linarith)
  · apply (hid (min 2 T) (le_min (by norm_num) hT) (min_le_left _ _)).mp
    rcases le_total 2 T with ht|ht
    · rw [min_eq_left ht]
      exact high hn hTn (Or.inr hj1) le_rfl ht
    · rw [min_eq_right ht,join n T j hT]
      exact low hn (Or.inr (by linarith)) hl hT le_rfl (by linarith)

theorem int_split (n j : ℕ) :
    (n:ℝ)-2*(j:ℝ) ≤ 0 ∨ 1 ≤ (n:ℝ)-2*(j:ℝ) := by
  rcases Nat.lt_or_ge (2*j) n with h|h
  · right
    have hc : (2:ℝ)*j+1 ≤ n := by exact_mod_cast (show 2*j+1 ≤ n from h)
    linarith
  · left
    have hc : (n:ℝ) ≤ 2*j := by exact_mod_cast h
    linarith

theorem branch_bound {n j : ℕ} {T S d : ℝ} (hn : 5 ≤ n) (ht : 1 ≤ T) (htn : T ≤ n)
    (hs : S ≤ (n:ℝ)-2) (he : (n:ℝ)-S = j*T+d) (hd : 0 ≤ d) (hdt : d ≤ T) :
    ((n:ℝ)-T)^2 ≤ B n * cost n T S j d := by
  have hnr : (5:ℝ) ≤ n := by exact_mod_cast hn
  have hc : S = (n:ℝ)-j*T-d := by linarith
  rw [hc]
  by_cases hz : j = 0
  · subst j
    simp only [Nat.cast_zero,zero_mul,zero_add] at he
    exact high hnr htn (Or.inl (by simp)) (by linarith) hdt
  have hj : (j:ℝ) = 1 ∨ 2 ≤ (j:ℝ) := by
    rcases (show j = 1 ∨ 2 ≤ j by omega) with h|h
    · exact Or.inl (by exact_mod_cast h)
    · exact Or.inr (by exact_mod_cast h)
  rcases le_total d 1 with hd1|hd1
  · rcases le_total (2-T) d with h|h
    · exact small hnr htn hj hd hd1 h
    · exact low hnr hj (int_split n j) ht hd h
  rcases le_total d 2 with hd2|hd2
  · have hl := int_split n (j+1)
    push_cast at hl
    exact middle hnr ht htn hj hl hd1 hd2 hdt
  · exact high hnr htn (Or.inr (by rcases hj with h|h <;> linarith)) hd2 hdt

def index (n : ℕ) (T S : ℝ) : ℕ := ⌊((n:ℝ)-S)/T⌋₊
def rem (n : ℕ) (T S : ℝ) := (n:ℝ) - S - index n T S * T
def value (n : ℕ) (T S : ℝ) := cost n T S (index n T S) (rem n T S)

theorem floor_bounds {n : ℕ} {T S : ℝ} (ht : 1 ≤ T) (hs : S ≤ (n:ℝ)-2) :
    0 ≤ rem n T S ∧ rem n T S < T := by
  have hp : 0 < T := by linarith
  have hlo := (le_div_iff₀ hp).mp (Nat.floor_le (div_nonneg (show 0 ≤ (n:ℝ)-S by linarith) hp.le))
  have hup := (div_lt_iff₀ hp).mp (Nat.lt_floor_add_one (((n:ℝ)-S)/T))
  unfold rem index
  constructor <;> linarith

theorem floor_branch_bound {n : ℕ} {T S : ℝ} (hn : 5 ≤ n) (ht : 1 ≤ T) (htn : T ≤ n)
    (hs : S ≤ (n:ℝ)-2) :
    ((n:ℝ)-T)^2 ≤ B n * value n T S := by
  obtain ⟨hl,hu⟩ := floor_bounds ht hs
  exact branch_bound hn ht htn hs (by unfold rem; ring) hl hu.le

end Branch
end

noncomputable section
open MeasureTheory Set Filter
open TrimDP Branch
open scoped ENNReal
namespace FreeEdge
attribute [local instance] TrimDP.unit_prob

/-- The segment formula on the original line uses the same strict comparison as packedPair. -/
theorem triangle {b t : ℝ} (h : b ≤ t) :
    (∫ x in Ico b t, x - b) = (t-b)^2/2 := by
  rw [← integral_Icc_eq_integral_Ico,integral_Icc_eq_integral_Ioc,
    ← intervalIntegral.integral_of_le h,
    intervalIntegral.integral_sub (f := fun x : ℝ => x) (g := fun _ => b)
      (continuous_id.intervalIntegrable b t)
      (continuous_const.intervalIntegrable b t),
    integral_id,intervalIntegral.integral_const,smul_eq_mul]
  ring

theorem ordered_tile {a b : ℝ} (hab : a ≤ b) :
    TrimDP.inv (tile a) (tile b) = (max 0 (a+1-b))^2/2 := by
  rw [slice_left]
  change (∫ x in Ico a (a+1), F (tile b) x) = _
  have he : (∫ x in Ico a (a+1), F (tile b) x) =
      ∫ x in Ico a (a+1), (Ico b (a+1)).indicator (fun z => z-b) x := by
    apply integral_congr_ae
    filter_upwards [ae_restrict_mem (μ := (volume : Measure ℝ))
      (measurableSet_Ico (a := a) (b := a+1))] with x hx
    rw [tile_cdf, min_eq_right (by linarith [hx.2] : x ≤ b+1)]
    by_cases hh : b ≤ x
    · rw [indicator_of_mem (show x ∈ Ico b (a+1) from ⟨hh,hx.2⟩),max_eq_left (sub_nonneg.mpr hh)]
    · rw [indicator_of_notMem (show x ∉ Ico b (a+1) from fun h => hh h.1),
        max_eq_right (sub_nonpos.mpr (le_of_not_ge hh))]
  rw [he,integral_indicator measurableSet_Ico,Measure.restrict_restrict measurableSet_Ico,
    inter_eq_left.mpr (Ico_subset_Ico hab le_rfl)]
  rcases le_total b (a+1) with h|h
  · rw [triangle h,max_eq_right (sub_nonneg.mpr h)]
  · simp [Ico_eq_empty_of_le h,max_eq_left (sub_nonpos.mpr h)]

theorem tile_psi (a b : ℝ) :
    TrimDP.inv (tile a) (tile b) = psi (a+1-b) := by
  rcases le_total a b with hab|hab
  · rw [ordered_tile hab,psi,if_pos (by linarith : a+1-b ≤ 1)]
  · have h := inv_compl (tile a) (tile b)
    rw [ordered_tile hab] at h
    rw [psi_above (by linarith : 1 ≤ a+1-b),show 2-(a+1-b) = b+1-a by ring]
    linarith only [h]

def plane (d : ℝ) : Set (ℝ × ℝ) := {p | p.2 < d-1+p.1}

theorem plane_meas (d : ℝ) : MeasurableSet (plane d) :=
  measurableSet_lt measurable_snd (measurable_const.add measurable_fst)

theorem plane_prob (d : ℝ) : (unitLaw.prod unitLaw).real (plane d) = psi d := by
  have hm (a : ℝ) : (tile a).μ = unitLaw.map (fun x => a+x) := by
    unfold unitLaw
    rw [translate_segment,add_zero]
    rfl
  have h := tile_psi (d-1) 0
  unfold TrimDP.inv at h
  rw [hm,hm,Measure.map_prod_map _ _ (measurable_const_add _) (measurable_const_add _),
    measureReal_def,Measure.map_apply ((measurable_const_add _).prodMap (measurable_const_add _))
      bad_meas,sub_add_cancel,sub_zero] at h
  simpa only [measureReal_def,plane,bad,preimage_setOf_eq,Prod.map_fst, Prod.map_snd, zero_add] using h

def wraps (T a x : ℝ) : ℤ := ⌊(a+x)/T⌋
def W (T a x : ℝ) : ℝ := (wraps T a x : ℝ)
def potential (T a : ℝ) := ∫ x, W T a x ∂unitLaw

theorem W_integrable {T : ℝ} (ht : 1 ≤ T) (a : ℝ) : Integrable (W T a) unitLaw := by
  have mono : Monotone (W T a) := by
    intro x y h
    exact Int.cast_le.mpr (Int.floor_mono (div_le_div_of_nonneg_right
      (add_le_add le_rfl h) (by linarith : 0 ≤ T)))
  change IntegrableOn (W T a) (Ico 0 1) volume
  exact ((mono.monotoneOn _).integrableOn_isCompact isCompact_Icc).mono_set Ico_subset_Icc_self

theorem zero_potential {T a : ℝ} (ht : 1 ≤ T) (ha : 0 ≤ a) (ha' : a+1 ≤ T) :
    potential T a = 0 := by
  have he : W T a =ᵐ[unitLaw] (fun _ => (0:ℝ)) := by
    filter_upwards [show ∀ᵐ x ∂unitLaw, x ∈ Ico (0:ℝ) 1 from ae_restrict_mem measurableSet_Ico]
      with x hx
    have h := fold_inside (L := T) (a := a) (x := x) (by linarith)
      (add_nonneg ha hx.1) (by linarith [hx.2])
    have hz : T * W T a x = 0 := by unfold W wraps; unfold fold at h; linarith only [h]
    exact (mul_eq_zero.mp hz).resolve_left (by linarith)
  rw [potential, integral_congr_ae he,integral_zero]

/-- Equality at the top of a strip belongs to that strip. This keeps ties strict. -/
theorem strip {T q z : ℝ} (ht : 0 < T) (k l : ℤ)
    (h₁ : ((k:ℝ)-1)*T < q) (h₂ : q ≤ (k:ℝ)*T)
    (h₃ : -T < z) (h₄ : z < T) (he : z = q - (l:ℝ)*T) :
    (if 0 < z then (1:ℝ) else 0) = (k:ℝ) - l := by
  have hl1 : k-1 ≤ l := by
    by_contra! h
    have h' : (l:ℝ) ≤ (k:ℝ)-2 := by exact_mod_cast (show l ≤ k-2 by omega)
    linarith only [h₁,h₄,he,mul_le_mul_of_nonneg_right h' ht.le]
  have hl2 : l ≤ k := by
    by_contra! h
    have h' : (k:ℝ)+1 ≤ (l:ℝ) := by exact_mod_cast (show k+1 ≤ l by omega)
    linarith only [h₂,h₃,he,mul_le_mul_of_nonneg_right h' ht.le]
  rcases (show l = k-1 ∨ l = k by omega) with h|h
  · subst l
    rw [Int.cast_sub,Int.cast_one] at he ⊢
    rw [if_pos (by linarith only [he,h₁] : 0 < z)]
    ring
  · subst l
    rw [if_neg (by linarith only [he,h₂] : ¬ 0 < z),sub_self]

theorem strips {T q z : ℝ} (ht : 0 < T) (l : ℤ)
    (h₁ : -(2*T) < q) (h₂ : q ≤ T)
    (h₃ : -T < z) (h₄ : z < T) (he : z = q - (l:ℝ)*T) :
    (if 0 < z then (1:ℝ) else 0) =
      (if 0 < q then (1:ℝ) else 0) + (if 0 < q+T then 1 else 0) - 1 - l := by
  by_cases hp : 0 < q
  · rw [if_pos hp,if_pos (show 0 < q+T by linarith),
      strip ht 1 l (by norm_num; linarith) (by simpa using h₂) h₃ h₄ he,Int.cast_one]
    ring
  rw [if_neg hp]
  by_cases hm : 0 < q+T
  · rw [if_pos hm,strip ht 0 l (by norm_num; linarith) (by norm_num; linarith) h₃ h₄ he,
      Int.cast_zero]
    ring
  · rw [if_neg hm,strip ht (-1) l (by norm_num; linarith) (by norm_num; linarith) h₃ h₄ he,
      Int.cast_neg,Int.cast_one]
    ring

def compareArc (T a b : ℝ) := {p : ℝ × ℝ | fold T b p.2 < fold T a p.1}

theorem compare_meas (T a b : ℝ) : MeasurableSet (compareArc T a b) :=
  measurableSet_lt ((fold_meas T b).comp measurable_snd) ((fold_meas T a).comp measurable_fst)

def ind (s : Set (ℝ × ℝ)) := s.indicator (fun _ => (1:ℝ))

theorem edge_point {T a b d : ℝ} (ht : 1 ≤ T) (j : ℤ) (hab : a+1-b = (j:ℝ)*T+d)
    (hd : 0 ≤ d) (hd' : d ≤ T) {p : ℝ × ℝ} (hx : p.1 ∈ Ico (0:ℝ) 1)
    (hy : p.2 ∈ Ico (0:ℝ) 1) :
    ind (compareArc T a b) p = ind (plane d) p + ind (plane (d+T)) p +
      ((j:ℝ)-1) + (W T b p.2 - W T a p.1) := by
  have ht' : 0 < T := by linarith
  have hx' := fold_mem ht' a p.1
  have hy' := fold_mem ht' b p.2
  let l := wraps T a p.1 - wraps T b p.2 - j
  let q := d-1+p.1-p.2
  have hq : -(2*T) < q := by unfold q; linarith [hx.1,hy.2]
  have hq' : q ≤ T := by unfold q; linarith [hx.2,hy.1]
  have he : fold T a p.1 - fold T b p.2 = q - (l:ℝ)*T := by
    unfold l q wraps fold
    push_cast
    linarith only [hab]
  have hc := strips ht' l hq hq' (by linarith [hx'.1,hy'.2] :
    -T < fold T a p.1 - fold T b p.2) (by linarith [hx'.2,hy'.1]) he
  simp only [show 0 < fold T a p.1 - fold T b p.2 ↔ fold T b p.2 < fold T a p.1 from sub_pos,
      show 0 < q ↔ p.2 < d-1+p.1 by unfold q; exact sub_pos,
      show 0 < q+T ↔ p.2 < d+T-1+p.1 by unfold q; constructor <;> intro h <;> linarith] at hc
  simp only [ind,indicator,compareArc,plane,mem_setOf_eq]
  rw [hc]
  unfold l W
  push_cast
  ring

theorem ind_int {s : Set (ℝ × ℝ)} (h : MeasurableSet s) :
    Integrable (ind s) (unitLaw.prod unitLaw) := (integrable_const _).indicator h

theorem ind_value {s : Set (ℝ × ℝ)} (h : MeasurableSet s) :
    (∫ p, ind s p ∂unitLaw.prod unitLaw) = (unitLaw.prod unitLaw).real s := by
  rw [ind, integral_indicator_const _ h,smul_eq_mul,mul_one]


theorem edge {T a b d : ℝ} (ht : 1 ≤ T) (j : ℤ) (hab : a+1-b = (j:ℝ)*T+d)
    (hd : 0 ≤ d) (hd' : d ≤ T) :
    packedPair T a b = ((j:ℝ) + psi d - psi (2-T-d)) + (potential T b - potential T a) := by
  have hu : ∀ᵐ x ∂unitLaw, x ∈ Ico (0:ℝ) 1 := ae_restrict_mem measurableSet_Ico
  have hmem : ∀ᵐ p ∂unitLaw.prod unitLaw, p ∈ Ico (0:ℝ) 1 ×ˢ Ico (0:ℝ) 1 := by
    apply (Measure.ae_prod_mem_iff_ae_ae_mem (measurableSet_Ico.prod measurableSet_Ico)).mpr
    filter_upwards [hu] with x hx
    filter_upwards [hu] with y hy
    exact ⟨hx,hy⟩
  have he : ind (compareArc T a b) =ᵐ[unitLaw.prod unitLaw]
      (fun p => ind (plane d) p + ind (plane (d+T)) p + ((j:ℝ)-1) +
        (W T b p.2 - W T a p.1)) := by
    filter_upwards [hmem] with p hp using edge_point ht j hab hd hd' hp.1 hp.2
  have h1 := ind_int (plane_meas d)
  have h2 := ind_int (plane_meas (d+T))
  have h3 := integrable_const (μ := unitLaw.prod unitLaw) ((j:ℝ)-1)
  have hy := (W_integrable ht b).comp_snd unitLaw
  have hx := (W_integrable ht a).comp_fst unitLaw
  change (unitLaw.prod unitLaw).real (compareArc T a b) = _
  rw [← ind_value (compare_meas T a b),integral_congr_ae he,
    integral_add ((h1.add'' h2).add'' h3) (hy.sub' hx),integral_add (h1.add'' h2) h3,
    integral_add h1 h2,integral_sub hy hx,integral_const,integral_fun_snd (W T b),
    integral_fun_fst (W T a),ind_value (plane_meas d),ind_value (plane_meas _),
    plane_prob,plane_prob,show 2-T-d=2-(d+T) by ring,psi_reflect]
  simp only [probReal_univ,one_smul,potential]
  ring

theorem regular_edge {T a b : ℝ} (ht : 1 ≤ T) (hh : a+1-b ∈ Icc (max 0 (2-T)) 1) :
    packedPair T a b = (a+1-b)^2/2 + (potential T b - potential T a) := by
  obtain ⟨h0,h1⟩ := max_le_iff.mp hh.1
  rw [edge (d := a+1-b) ht 0 (by simp) h0 (hh.2.trans ht),
      psi_mid h0 hh.2,psi_small (sub_nonpos.mpr h1),Int.cast_zero,zero_add,sub_zero]


def corrected (T : ℝ) (a : ℕ → ℝ) (i : ℕ) :=
  packedPair T (a i) (a (i+1)) - (potential T (a (i+1)) - potential T (a i))

theorem corrected_sum (T : ℝ) (a : ℕ → ℝ) (n : ℕ) :
    (∑ i ∈ Finset.range (n-1), corrected T a i) =
    packedEnergy n T a - (potential T (a (n-1)) - potential T (a 0)) := by
  unfold corrected packedEnergy
  rw [Finset.sum_sub_distrib, Finset.sum_range_sub (fun i => potential T (a i))]

theorem gap_sum (a : ℕ → ℝ) {n : ℕ} (hn : 1 ≤ n) :
    (∑ i ∈ Finset.range (n-1), gap a i) = (n:ℝ)-1 - (a (n-1) - a 0) := by
  have he (i : ℕ) : gap a i = 1 - (a (i+1) - a i) := by unfold gap; ring
  simp only [he]
  rw [Finset.sum_sub_distrib,Finset.sum_range_sub a,Finset.sum_const,
    Finset.card_range,nsmul_eq_mul,mul_one,Nat.cast_sub hn,Nat.cast_one]

theorem regular_corrected {T : ℝ} {a : ℕ → ℝ} {i : ℕ} (ht : 1 ≤ T)
    (h : gap a i ∈ Icc (max 0 (2-T)) 1) :
    corrected T a i = (gap a i)^2/2 := by
  unfold gap at *
  rw [corrected,regular_edge ht h,add_sub_cancel_right]

theorem ordinary_sum {T : ℝ} {a : ℕ → ℝ} (ht : 1 ≤ T) (I : Finset ℕ) (hI : 0 < (I.card:ℝ))
    (hr : ∀ i ∈ I, gap a i ∈ Icc (max 0 (2-T)) 1) :
    let S := ∑ i ∈ I, gap a i
    (I.card:ℝ)*(max 0 (2-T)) ≤ S ∧ S ≤ (I.card:ℝ) ∧
      S^2/(2*(I.card:ℝ)) ≤ ∑ i ∈ I, corrected T a i := by
  intro S
  constructor
  · have h := Finset.sum_le_sum (s := I) (fun i hi => (hr i hi).1)
    simpa only [Finset.sum_const,nsmul_eq_mul] using h
  constructor
  · have h := Finset.sum_le_sum (s := I) (fun i hi => (hr i hi).2)
    simpa only [Finset.sum_const,nsmul_eq_mul,mul_one] using h
  have hcs := Finset.sum_mul_sq_le_sq_mul_sq I (fun _ => (1:ℝ)) (gap a)
  simp only [one_mul,one_pow,Finset.sum_const,nsmul_eq_mul,mul_one] at hcs
  have he : (∑ i ∈ I, corrected T a i) = (∑ i ∈ I, gap a i ^ 2)/2 := by
    rw [Finset.sum_div]
    exact Finset.sum_congr rfl fun i hi => regular_corrected ht (hr i hi)
  rw [he,div_le_iff₀ (by positivity : 0 < 2*(I.card:ℝ))]
  unfold S
  linarith only [hcs]

/-- Only one edge is exempt from the overlap interval. Its displacement is determined
    by the two ends, with no nonnegativity condition on that displacement. -/
theorem one_free_edge {n k : ℕ} {T : ℝ} {a : ℕ → ℝ} (hn : 3 ≤ n) (ht : 1 ≤ T)
    (hk : k < n-1) (h0 : a 0 = 0) (hend : a (n-1) = T-1)
    (hr : ∀ i ∈ (Finset.range (n-1)).erase k, gap a i ∈ Icc (max 0 (2-T)) 1) :
    ∃ S : ℝ, ((n:ℝ)-2)*max 0 (2-T) ≤ S ∧ S ≤ (n:ℝ)-2 ∧
      gap a k = (n:ℝ)-T-S ∧ Branch.value n T S ≤ packedEnergy n T a := by
  let I := (Finset.range (n-1)).erase k
  have hm := Finset.mem_range.mpr hk
  have hcard : (I.card:ℝ) = (n:ℝ)-2 := by
    rw [show I.card = n-2 by
      unfold I
      rw [Finset.card_erase_of_mem hm, Finset.card_range]
      omega, Nat.cast_sub (show 2 ≤ n by omega)]
    norm_num
  have hn' : (3:ℝ) ≤ n := by exact_mod_cast hn
  let S := ∑ i ∈ I, gap a i
  have ho := ordinary_sum (a := a) ht I (by linarith) hr
  change (I.card:ℝ)*max 0 (2-T) ≤ S ∧ S ≤ (I.card:ℝ) ∧
    S^2/(2*(I.card:ℝ)) ≤ ∑ i ∈ I, corrected T a i at ho
  rw [hcard] at ho
  obtain ⟨hmin,hmax,hcs⟩ := ho
  have htel : gap a k + S = (n:ℝ)-1-(a (n-1)-a 0) :=
    (Finset.add_sum_erase _ (gap a) hm).trans (gap_sum a (by omega))
  have hf : gap a k = (n:ℝ)-T-S := by linarith only [htel,hend,h0]
  refine ⟨S,hmin,hmax,hf,?_⟩
  let j := Branch.index n T S
  let d := Branch.rem n T S
  obtain ⟨hd,hdT⟩ := Branch.floor_bounds ht hmax
  have hrepr : a k+1-a (k+1) = (((j:ℤ)-1 : ℤ) : ℝ)*T+d := by
    rw [Int.cast_sub,Int.cast_one,Int.cast_natCast]
    unfold gap at hf
    unfold d Branch.rem j
    linarith only [hf]
  have hfree : corrected T a k = (j:ℝ)-1 + psi d - psi (2-T-d) := by
    unfold corrected
    rw [edge ht ((j:ℤ)-1) hrepr hd hdT.le, add_sub_cancel_right,
        Int.cast_sub,Int.cast_one,Int.cast_natCast]
  have he : corrected T a k + (∑ i ∈ I, corrected T a i) =
      packedEnergy n T a - (potential T (a (n-1)) - potential T (a 0)) :=
    (Finset.add_sum_erase _ (corrected T a) hm).trans (corrected_sum T a n)
  rw [hfree,hend,h0,zero_potential ht (by linarith : 0 ≤ T-1) (by linarith),
    zero_potential ht (a := 0) le_rfl (by linarith)] at he
  change S^2/(2*((n:ℝ)-2)) + (j:ℝ)-1 + psi d - psi (2-T-d) ≤ _
  linarith only [he,hcs]

theorem packed_bound {n k : ℕ} {T : ℝ} {a : ℕ → ℝ} (hn : 5 ≤ n) (ht : 1 ≤ T)
    (htn : T ≤ n) (hk : k < n-1) (h0 : a 0 = 0) (hend : a (n-1) = T-1)
    (hr : ∀ i ∈ (Finset.range (n-1)).erase k, gap a i ∈ Icc (max 0 (2-T)) 1) :
    ((n:ℝ)-T)^2 ≤ B n * packedEnergy n T a := by
  obtain ⟨S,_,hs,_,he⟩ := one_free_edge (by omega : 3 ≤ n) ht hk h0 hend hr
  exact (floor_branch_bound hn ht htn hs).trans
    (mul_le_mul_of_nonneg_left he (B_pos (by exact_mod_cast hn)).le)

end FreeEdge
end

noncomputable section
open MeasureTheory Set Filter
open TrimDP Branch FreeEdge
open scoped ENNReal
namespace TwoPass
attribute [local instance] TrimDP.unit_prob

def start (b : ℝ) (i : ℕ) : ℝ := i*b

/-- Each input is a probability on the line, already in unit-mass coordinates. -/
def family (L b : ℝ) (i : ℕ) : Measure ℝ := unitLaw.map (fold L (start b i))

theorem family_arc {L : ℝ} (hL : 1 ≤ L) (b : ℝ) (i : ℕ) :
    family L b i = (arc hL (start b i)).law.μ := by
  change unitLaw.map _ = (volume.restrict (Ico (0:ℝ) (0+1))).map _
  rw [zero_add]
  rfl

theorem family_fits {L : ℝ} (hL : 1 ≤ L) (b : ℝ) (i : ℕ) :
    family L b i ≤ volume.restrict (Ico 0 L) := by
  rw [family_arc hL]
  exact (arc hL _).inside

theorem family_law {L : ℝ} (hL : 1 ≤ L) (b : ℝ) (i : ℕ) :
    IsProbabilityMeasure (family L b i) ∧ NoAtoms (family L b i) := by
  rw [family_arc hL]
  exact ⟨(arc hL _).law.prob,(arc hL _).law.atomless⟩

theorem family_energy {L : ℝ} (hL : 1 ≤ L) (b : ℝ) (n : ℕ) :
    adjacentEnergy (family L b) n = packedEnergy n L (start b) := by
  unfold adjacentEnergy packedEnergy
  apply Finset.sum_congr rfl
  intro i _
  rw [family_arc hL,family_arc hL]
  exact arc_inv hL (start b i) (start b (i+1))

/-- A first-pass interval which is covered before wrapping retains its full length. -/
theorem covers {L b : ℝ} (hL : 1 ≤ L) (i : ℕ) (s : Set ℝ) (hs : MeasurableSet s)
    (hc : s ∩ Ico 0 L ⊆ Ico (start b i) (start b i+1)) :
    (family L b i) s = (volume.restrict (Ico 0 L)) s := by
  apply le_antisymm (family_fits hL b i s)
  let a := start b i
  have he : unitLaw.map (fun x => a+x) = volume.restrict (Ico a (a+1)) := by
    unfold unitLaw
    rw [translate_segment,add_zero]
  rw [family,Measure.map_apply (fold_meas _ _) hs, Measure.restrict_apply hs]
  calc
    _ = (volume.restrict (Ico a (a+1))) (s ∩ Ico 0 L) := by
      rw [Measure.restrict_apply (hs.inter measurableSet_Ico), inter_eq_left.mpr hc]
    _ = unitLaw ((fun x => a+x) ⁻¹' (s ∩ Ico 0 L)) := by
      rw [← he, Measure.map_apply (measurable_const_add _) (hs.inter measurableSet_Ico)]
    _ ≤ _ := by
      apply measure_mono
      intro x hx
      change a+x ∈ s ∩ Ico 0 L at hx
      change fold L a x ∈ s
      rw [fold_inside (by linarith) hx.2.1 hx.2.2]
      exact hx.1

theorem piece_diff (s t : EReal) : piece s t = lower t \ lower s := by
  ext x
  change (s ≤ (x:EReal) ∧ (x:EReal) < t) ↔ (x:EReal) < t ∧ ¬ (x:EReal) < s
  rw [not_lt,and_comm]

theorem piece_meas (s t : EReal) : MeasurableSet (piece s t) := by
  rw [piece_diff]
  exact (lower_meas t).diff (lower_meas s)

theorem total_length {n : ℕ} {c : ℕ → EReal} {L : ℝ} (hc : legal n ⊤ c) (hL : 1 ≤ L) :
    (∑ i ∈ Finset.range n, (volume.restrict (Ico 0 L)).real (piece (c i) (c (i+1)))) = L := by
  let v : Measure ℝ := volume.restrict (Ico 0 L)
  let F (i : ℕ) := v.real (lower (c i))
  have hi : IsFiniteMeasure v := by unfold v; infer_instance
  calc
    _ = ∑ i ∈ Finset.range n, (F (i+1) - F i) := by
      apply Finset.sum_congr rfl
      intro i h
      rw [piece_diff]
      exact measureReal_diff (lower_mono (hc.2.2 i (Finset.mem_range.mp h))) (lower_meas (c i))
    _ = F n - F 0 := Finset.sum_range_sub F n
    _ = L := by
      unfold F v
      rw [hc.2.1,hc.1,show lower ⊤ = univ by ext; simp [lower],
        show lower ⊥ = ∅ by ext; simp [lower],measureReal_empty,sub_zero,
        measureReal_def,Measure.restrict_apply_univ,Real.volume_Ico,
        sub_zero,ENNReal.toReal_ofReal (by linarith)]

theorem cut_le {n : ℕ} {L : ℝ} (hL : 1 ≤ L) (b : ℝ) (c : ℕ → EReal) (hc : legal n ⊤ c) :
    cutScore (family L b) n c ≤ L := by
  apply le_trans _ (total_length hc hL).le
  apply Finset.sum_le_sum
  intro i _
  exact ENNReal.toReal_mono (measure_ne_top _ _) (family_fits hL b i _)


/-- The internal cuts are the ends of successive lifted intervals, capped at L. -/
def cuts (n : ℕ) (L b : ℝ) (i : ℕ) : EReal :=
  if i = 0 then ⊥ else if i = n then ⊤ else ↑(min L (((i:ℝ)-1)*b+1))

theorem cuts_legal {n : ℕ} {b : ℝ} (hn : 1 ≤ n) (hb : 0 ≤ b) (L : ℝ) :
    legal n ⊤ (cuts n L b) := by
  refine ⟨if_pos rfl,by simp [cuts,show n ≠ 0 by omega],?_⟩
  intro i hi
  by_cases hz : i = 0
  · rw [hz,show cuts n L b 0 = ⊥ from if_pos rfl]
    exact bot_le
  by_cases he : i+1 = n
  · rw [he,show cuts n L b n = ⊤ by simp [cuts,show n ≠ 0 by omega]]
    exact le_top
  simp only [cuts,if_neg hz,if_neg hi.ne,if_neg he,if_neg (Nat.succ_ne_zero i),
    EReal.coe_le_coe_iff,Nat.cast_add,Nat.cast_one]
  exact min_le_min le_rfl (add_le_add (mul_le_mul_of_nonneg_right (by linarith) hb) le_rfl)

theorem cuts_cover {n i : ℕ} {L b : ℝ} (hi : i < n) (hb : b ≤ 1)
    (he : start b (n-1)+1 = 2*L) :
    piece (cuts n L b i) (cuts n L b (i+1)) ∩ Ico 0 L ⊆ Ico (start b i) (start b i+1) := by
  rintro x ⟨⟨hx,hx'⟩,hx0,hxL⟩
  constructor
  · by_cases hz : i = 0
    · simpa [hz,start] using hx0
    simp only [cuts,if_neg hz,if_neg hi.ne,EReal.coe_le_coe_iff] at hx
    rcases min_le_iff.mp hx with h|h
    · exact False.elim (not_lt.mpr h hxL)
    · unfold start
      linarith
  · by_cases hend : i+1 = n
    · have he' : i = n-1 := by omega
      rw [he',he]
      linarith
    simp only [cuts,if_neg (Nat.succ_ne_zero i),if_neg hend,EReal.coe_lt_coe_iff,
        Nat.cast_add,Nat.cast_one,add_sub_cancel_right] at hx'
    exact (lt_min_iff.mp hx').2


theorem cuts_exact {n : ℕ} {L b : ℝ} (hn : 1 ≤ n) (hL : 1 ≤ L) (hb : 0 ≤ b)
    (hb1 : b ≤ 1) (he : start b (n-1)+1 = 2*L) :
    cutScore (family L b) n (cuts n L b) = L := by
  have hc := cuts_legal hn hb L
  apply Eq.trans _ (total_length hc hL)
  apply Finset.sum_congr rfl
  intro i hi
  exact congrArg ENNReal.toReal
    (covers hL i _ (piece_meas _ _) (cuts_cover (Finset.mem_range.mp hi) hb1 he))

theorem cuts_greatest {n : ℕ} {L b : ℝ} (hn : 1 ≤ n) (hL : 1 ≤ L) (hb : 0 ≤ b)
    (hb1 : b ≤ 1) (he : start b (n-1)+1 = 2*L) :
    IsGreatest (cutScore (family L b) n '' {c | legal n ⊤ c}) L := by
  constructor
  · exact ⟨cuts n L b,cuts_legal hn hb L,cuts_exact hn hL hb hb1 he⟩
  · rintro _ ⟨c,h,rfl⟩
    exact cut_le hL b c h

theorem last_potential {L a : ℝ} (hL : 1 ≤ L) (ha : a+1 = 2*L) :
    potential L a = 1 := by
  have he : W L a =ᵐ[unitLaw] (fun _ => (1:ℝ)) := by
    filter_upwards [show ∀ᵐ x ∂unitLaw, x ∈ Ico (0:ℝ) 1 from ae_restrict_mem measurableSet_Ico]
      with x hx
    have hl : 0 < L := by linarith
    have hf : wraps L a x = 1 := by
      apply Int.floor_eq_iff.mpr
      rw [Int.cast_one]
      exact ⟨(le_div_iff₀ hl).mpr (by linarith [hx.1]),
        (div_lt_iff₀ hl).mpr (by linarith [hx.2])⟩
    rw [W,hf,Int.cast_one]
  rw [potential,integral_congr_ae he,integral_const,probReal_univ,one_smul]

theorem family_sum {n : ℕ} {L b : ℝ} (hn : 1 ≤ n) (hL : 1 ≤ L)
    (hb : 1-b ∈ Icc (max 0 (2-L)) 1) (he : start b (n-1)+1 = 2*L) :
    adjacentEnergy (family L b) n = 1+((n:ℝ)-1)*((1-b)^2/2) := by
  have h0 : start b 0 = 0 := by simp [start]
  have hg (i : ℕ) : gap (start b) i = 1-b := by
    unfold gap start
    push_cast
    ring
  have hq (i : ℕ) : corrected L (start b) i = (1-b)^2/2 := by
    rw [regular_corrected (a := start b) (i := i) hL (by rwa [hg]),hg]
  have ht := corrected_sum L (start b) n
  rw [last_potential hL he,h0,zero_potential hL le_rfl (by linarith)] at ht
  simp only [hq,Finset.sum_const,Finset.card_range,nsmul_eq_mul,Nat.cast_sub hn,Nat.cast_one] at ht
  rw [family_energy hL]
  linarith only [ht]

/-- Unscaled width, advance, and period. Input laws use normalized coordinates. -/
def Q (n : ℕ) : ℝ := 2*(n:ℝ)
def advance (n : ℕ) : ℝ := Q n-4
def H (n : ℕ) : ℝ := (n:ℝ)^2-2*n+2
def length (n : ℕ) := H n/Q n
def stride (n : ℕ) := advance n/Q n
def witness (n : ℕ) := family (length n) (stride n)

theorem parameters {n : ℕ} (hn : 5 ≤ n) :
    1 ≤ length n ∧ 0 ≤ stride n ∧ stride n ≤ 1 ∧
    1-stride n ∈ Icc (max 0 (2-length n)) 1 ∧
    start (stride n) (n-1)+1 = 2*length n := by
  have hn' : (5:ℝ) ≤ n := by exact_mod_cast hn
  have hq : 0 < Q n := by unfold Q; linarith
  have ha : 0 ≤ advance n := by unfold advance Q; linarith
  have hb : 0 ≤ stride n := div_nonneg ha hq.le
  have hb1 : stride n ≤ 1 := (div_le_iff₀ hq).mpr (by unfold advance; linarith)
  have hw : 1+stride n < length n := by
    unfold stride length
    rw [lt_div_iff₀ hq,add_mul,div_mul_cancel₀ _ hq.ne']
    unfold advance Q H
    nlinarith [sq_nonneg ((n:ℝ)-5)]
  refine ⟨by linarith,hb,hb1,⟨max_le (by linarith) (by linarith),by linarith⟩,?_⟩
  rw [start, Nat.cast_sub (by omega : 1 ≤ n), Nat.cast_one]
  unfold length stride
  field_simp
  unfold H advance Q
  ring

theorem normalized_energy {n : ℕ} (hn : 5 ≤ n) :
    adjacentEnergy (witness n) n = (8*((n:ℝ)-1)+Q n^2)/Q n^2 := by
  obtain ⟨hL,_,_,hgap,he⟩ := parameters hn
  have hq : 0 < Q n := by
    unfold Q
    have : 0 < n := by omega
    positivity
  rw [witness, family_sum (by omega : 1 ≤ n) hL hgap he]
  unfold stride advance
  field_simp
  ring

/-- Attainment comes from explicit cuts, independently of the universal estimate. -/
theorem twoPass_witness {n : ℕ} (hn : 5 ≤ n) :
    (∀ i, IsProbabilityMeasure (witness n i) ∧ NoAtoms (witness n i)) ∧
    legal n ⊤ (cuts n (length n) (stride n)) ∧
    cutScore (witness n) n (cuts n (length n) (stride n)) = length n ∧
    IsGreatest (cutScore (witness n) n '' {c | legal n ⊤ c}) (length n) ∧
    (n:ℝ)-length n = ((n:ℝ)*Q n-H n)/Q n ∧
    adjacentEnergy (witness n) n = (8*((n:ℝ)-1)+Q n^2)/Q n^2 ∧
    0 < adjacentEnergy (witness n) n ∧
    ((n:ℝ)-length n)^2 / adjacentEnergy (witness n) n = B n := by
  obtain ⟨hL,hb,hb1,_,he⟩ := parameters hn
  have h1 : 1 ≤ n := by omega
  have hn' : (5:ℝ) ≤ n := by exact_mod_cast hn
  have hq : 0 < Q n := by unfold Q; linarith
  have hE := normalized_energy hn
  have hp : 0 < adjacentEnergy (witness n) n := by
    rw [hE]
    exact div_pos (by linarith [sq_nonneg (Q n)]) (by positivity)
  refine ⟨family_law hL (stride n),cuts_legal h1 hb _,cuts_exact h1 hL hb hb1 he,
    cuts_greatest h1 hL hb hb1 he,?_,hE,hp,?_⟩
  · unfold length
    field_simp
  · rw [div_eq_iff hp.ne',hE]
    unfold length
    field_simp
    unfold H Q B
    ring

end TwoPass
end

noncomputable section
open MeasureTheory Set
open TrimDP Branch

namespace SharpTrimming

/-- Only the first n inputs enter either quantity. -/
def admissible (n : ℕ) (μ : ℕ → Measure ℝ) :=
  (∀ i < n, IsProbabilityMeasure (μ i)) ∧ (∀ i < n, NoAtoms (μ i))

def retained (n : ℕ) (μ : ℕ → Measure ℝ) :=
  sSup (cutScore μ n '' {c | legal n ⊤ c})

def R (n : ℕ) (μ : ℕ → Measure ℝ) := (n:ℝ) - retained n μ

def ratios (n : ℕ) : Set ℝ :=
  {z | ∃ μ : ℕ → Measure ℝ, admissible n μ ∧ 0 < adjacentEnergy μ n ∧
    R n μ ^ 2 / adjacentEnergy μ n = z}

theorem upper {n : ℕ} (hn : 5 ≤ n) (μ : ℕ → Measure ℝ) (hp : admissible n μ) :
    IsGreatest (cutScore μ n '' {c | legal n ⊤ c}) (retained n μ) ∧
    retained n μ ∈ Icc (1:ℝ) (n:ℝ) ∧ R n μ ^ 2 ≤ B n * adjacentEnergy μ n := by
  obtain ⟨L,hL,hmax,hpck⟩ := measures_to_packed μ (by omega : 2 ≤ n) hp.1 hp.2
  have hret : retained n μ = L := hmax.csSup_eq
  have hk : 0 < n-1 := by omega
  obtain ⟨a,h0,hend,hr,hE⟩ := hpck 0 hk
  have hb := FreeEdge.packed_bound hn hL.1 hL.2 hk h0 hend hr
  have hB : 0 < B n := B_pos (by exact_mod_cast hn)
  unfold R
  rw [hret]
  exact ⟨hmax,hL,hb.trans (mul_le_mul_of_nonneg_left hE hB.le)⟩

theorem attainment {n : ℕ} (hn : 5 ≤ n) :
    admissible n (TwoPass.witness n) ∧
    retained n (TwoPass.witness n) = TwoPass.H n / TwoPass.Q n ∧
    0 < adjacentEnergy (TwoPass.witness n) n ∧
    R n (TwoPass.witness n)^2 / adjacentEnergy (TwoPass.witness n) n = B n := by
  obtain ⟨hlaw,_,_,hmax,_,_,hpos,heq⟩ := TwoPass.twoPass_witness hn
  have hret : retained n (TwoPass.witness n) = TwoPass.length n := hmax.csSup_eq
  refine ⟨⟨fun i _ => (hlaw i).1,fun i _ => (hlaw i).2⟩, hret,hpos,?_⟩
  rwa [R,hret]

/-- Every atomless family of probabilities on the real line satisfies the bound, even at zero
    energy. A two-pass family attains the maximum of the positive-energy ratios. -/
theorem sharp_trimming {n : ℕ} (hn : 5 ≤ n) :
    (∀ μ : ℕ → Measure ℝ, admissible n μ →
      IsGreatest (cutScore μ n '' {c | legal n ⊤ c}) (retained n μ) ∧
      retained n μ ∈ Icc (1:ℝ) (n:ℝ) ∧
      R n μ ^ 2 ≤ (((n:ℝ)^2 + 2*n - 2)/4) * adjacentEnergy μ n) ∧
    (admissible n (TwoPass.witness n) ∧
      retained n (TwoPass.witness n) = TwoPass.H n / TwoPass.Q n ∧
      0 < adjacentEnergy (TwoPass.witness n) n ∧
      R n (TwoPass.witness n)^2 / adjacentEnergy (TwoPass.witness n) n =
        ((n:ℝ)^2 + 2*n - 2)/4) ∧
    IsGreatest (ratios n) (((n:ℝ)^2 + 2*n - 2)/4) := by
  have hw := attainment hn
  refine ⟨upper hn,hw,⟨?_,?_⟩⟩
  · exact ⟨TwoPass.witness n,hw.1,hw.2.2.1,hw.2.2.2⟩
  · rintro _ ⟨μ,hμ,hpos,rfl⟩
    exact (div_le_iff₀ hpos).mpr (upper hn μ hμ).2.2

end SharpTrimming
end



#check Branch.floor_branch_bound
#check FreeEdge.edge
#check FreeEdge.one_free_edge
#check FreeEdge.packed_bound
#check TwoPass.twoPass_witness
#check SharpTrimming.sharp_trimming
#print axioms Branch.psi_small
#print axioms Branch.psi_mid
#print axioms Branch.psi_above
#print axioms Branch.psi_big
#print axioms Branch.psi_reflect
#print axioms Branch.B_min
#print axioms Branch.B_pos
#print axioms Branch.factor
#print axioms Branch.sum_square
#print axioms Branch.weight_square
#print axioms Branch.quadratic
#print axioms Branch.flat
#print axioms Branch.concave_segment
#print axioms Branch.neg_identity
#print axioms Branch.bottom_large
#print axioms Branch.bottom_concave
#print axioms Branch.negative
#print axioms Branch.low
#print axioms Branch.small
#print axioms Branch.high
#print axioms Branch.join
#print axioms Branch.middle
#print axioms Branch.int_split
#print axioms Branch.branch_bound
#print axioms Branch.floor_bounds
#print axioms Branch.floor_branch_bound
#print axioms FreeEdge.triangle
#print axioms FreeEdge.ordered_tile
#print axioms FreeEdge.tile_psi
#print axioms FreeEdge.plane_meas
#print axioms FreeEdge.plane_prob
#print axioms FreeEdge.W_integrable
#print axioms FreeEdge.zero_potential
#print axioms FreeEdge.strip
#print axioms FreeEdge.strips
#print axioms FreeEdge.compare_meas
#print axioms FreeEdge.edge_point
#print axioms FreeEdge.ind_int
#print axioms FreeEdge.ind_value
#print axioms FreeEdge.edge
#print axioms FreeEdge.regular_edge
#print axioms FreeEdge.corrected_sum
#print axioms FreeEdge.gap_sum
#print axioms FreeEdge.regular_corrected
#print axioms FreeEdge.ordinary_sum
#print axioms FreeEdge.one_free_edge
#print axioms FreeEdge.packed_bound
#print axioms TwoPass.family_arc
#print axioms TwoPass.family_fits
#print axioms TwoPass.family_law
#print axioms TwoPass.family_energy
#print axioms TwoPass.covers
#print axioms TwoPass.piece_diff
#print axioms TwoPass.piece_meas
#print axioms TwoPass.total_length
#print axioms TwoPass.cut_le
#print axioms TwoPass.cuts_legal
#print axioms TwoPass.cuts_cover
#print axioms TwoPass.cuts_exact
#print axioms TwoPass.cuts_greatest
#print axioms TwoPass.last_potential
#print axioms TwoPass.family_sum
#print axioms TwoPass.parameters
#print axioms TwoPass.normalized_energy
#print axioms TwoPass.twoPass_witness
#print axioms SharpTrimming.upper
#print axioms SharpTrimming.attainment
#print axioms SharpTrimming.sharp_trimming
