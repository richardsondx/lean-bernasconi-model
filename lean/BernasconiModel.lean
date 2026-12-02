import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-bernasconi-model, Tier 1 pilot

This library builds the recorded problem-level layer
of low-autocorrelation sequences in the Bernasconi
model. It records an autocorrelation energy value
built from the first three off-peak autocorrelation
values, a four term extension of that energy value,
and a merit factor value. It states the Bernasconi
merit factor class as a recorded schema form in the
same file.

The proved layer is elementary real algebra. The
autocorrelation energy is recorded as
c1^2 + c2^2 + c3^2, the sum of squares of the first
three recorded off-peak autocorrelation values, and
this file proves its positivity at a nonzero term,
its vanishing at zero terms, its nonnegativity, a
swap identity, and the growth of the energy when a
fourth squared term is added. The merit factor is
recorded as n^2 / (2 * E), with length value n and
energy value E, and this file proves its positivity,
its vanishing at zero length, its factor 4 growth
when the length doubles, and its halving when the
energy doubles. The binary sequence itself, and the
autocorrelation sums that produce the recorded
values, are not built here.

The stated layer is the sequence layer. The
Bernasconi merit factor class (bench task
labs-bernasconi) is stated as a recorded schema form
with named parameters. The schema form is labelled
a recorded schema form in its docstring. No binary
sequence, no search result, and no optimal merit
factor result of that layer is proved here. That
layer is the GAP step.

The expansion recount records a borderline call for
this area. The Bernasconi model shares Ising
variables with spin models. No library holds binary
sequences or autocorrelation energy, and no file on
either side names Bernasconi. The recount is in the
expansion run workspace, file
evidence/mapping-bench-recount-v01.md.

The problem class this library records:
low-autocorrelation sequences in the Bernasconi
model, bench task labs-bernasconi. The model is
Bernasconi, Journal de Physique 48 (1987). The best
merit factor at each length is open. Golay's
conjectured ceiling is recorded in GAP.md as a
conjecture.

This file proves the first theorems of the recorded
problem-level class. It states recorded schema forms
of the Bernasconi classes. It does not prove them.
GAP.md names each gap.
-/

namespace BernasconiModel

/-- The recorded autocorrelation energy value:
c1^2 + c2^2 + c3^2, the sum of squares of the first
three recorded off-peak autocorrelation values. The
binary sequence and the autocorrelation sums are
not built here. -/
noncomputable def autocorrEnergy (c1 c2 c3 : ℝ) : ℝ :=
  c1 ^ 2 + c2 ^ 2 + c3 ^ 2

/-- The recorded four term autocorrelation energy
value: c1^2 + c2^2 + c3^2 + c4^2. -/
noncomputable def autocorrEnergy4
    (c1 c2 c3 c4 : ℝ) : ℝ :=
  c1 ^ 2 + c2 ^ 2 + c3 ^ 2 + c4 ^ 2

/-- The recorded merit factor value: n^2 / (2 * E),
with length value n and energy value E. -/
noncomputable def meritFactor (n E : ℝ) : ℝ :=
  n ^ 2 / (2 * E)

/-- A recorded schema form of the Bernasconi merit
factor class, bench task labs-bernasconi.
`BernasconiClass` is a parameter: `BernasconiClass F`
marks the merit factor value F as the merit factor
of a binary sequence in the Bernasconi model in the
recorded class. The schema says a merit factor value
exists in the recorded class above a recorded
threshold parameter. The sequence itself, and the
best merit factor at each length, are not built
here. That layer is the GAP step. This file does
not prove this statement. -/
def BernasconiStatement (BernasconiClass : ℝ → Prop)
    (threshold : ℝ) : Prop :=
  ∃ F : ℝ, BernasconiClass F ∧ threshold < F

/-- The autocorrelation energy value is positive
when the first term is nonzero. The term being
nonzero is a hypothesis of the theorem. -/
theorem autocorrEnergy_pos {c1 c2 c3 : ℝ}
    (h : c1 ≠ 0) : 0 < autocorrEnergy c1 c2 c3 := by
  unfold autocorrEnergy
  have h1 : 0 < c1 ^ 2 := by
    apply sq_pos_of_ne_zero
    exact h
  linarith [sq_nonneg c2, sq_nonneg c3]

/-- The autocorrelation energy value vanishes at
zero terms. -/
theorem autocorrEnergy_zero :
    autocorrEnergy 0 0 0 = 0 := by
  unfold autocorrEnergy
  norm_num

/-- The autocorrelation energy value is
nonnegative. -/
theorem autocorrEnergy_nonneg (c1 c2 c3 : ℝ) :
    0 ≤ autocorrEnergy c1 c2 c3 := by
  unfold autocorrEnergy
  linarith [sq_nonneg c1, sq_nonneg c2, sq_nonneg c3]

/-- The autocorrelation energy value is unchanged
by swapping the first two terms. -/
theorem autocorrEnergy_swap (c1 c2 c3 : ℝ) :
    autocorrEnergy c1 c2 c3
      = autocorrEnergy c2 c1 c3 := by
  unfold autocorrEnergy
  ring

/-- Adding a fourth squared term grows the recorded
energy: the three term value is at most the four
term value. -/
theorem autocorrEnergy_le_energy4
    (c1 c2 c3 c4 : ℝ) :
    autocorrEnergy c1 c2 c3
      ≤ autocorrEnergy4 c1 c2 c3 c4 := by
  unfold autocorrEnergy autocorrEnergy4
  linarith [sq_nonneg c4]

/-- The four term energy value is positive when the
fourth term is nonzero. The term being nonzero is
a hypothesis of the theorem. -/
theorem autocorrEnergy4_pos {c1 c2 c3 c4 : ℝ}
    (h : c4 ≠ 0) :
    0 < autocorrEnergy4 c1 c2 c3 c4 := by
  unfold autocorrEnergy4
  have h1 : 0 < c4 ^ 2 := by
    apply sq_pos_of_ne_zero
    exact h
  linarith [sq_nonneg c1, sq_nonneg c2, sq_nonneg c3]

/-- The merit factor value is positive at positive
data. The length being nonzero and the positivity
of E are hypotheses of the theorem. -/
theorem meritFactor_pos {n E : ℝ} (hn : n ≠ 0)
    (hE : 0 < E) : 0 < meritFactor n E := by
  unfold meritFactor
  apply div_pos
  · apply sq_pos_of_ne_zero
    exact hn
  · linarith

/-- The merit factor value vanishes at zero
length. -/
theorem meritFactor_zero_n (E : ℝ) :
    meritFactor 0 E = 0 := by
  unfold meritFactor
  norm_num

/-- Doubling the length multiplies the merit factor
value by 4. The energy value is nonzero, a
hypothesis of the theorem. -/
theorem meritFactor_double_n {n E : ℝ} (hE : E ≠ 0) :
    meritFactor (2 * n) E = 4 * meritFactor n E := by
  have h2E : (2 : ℝ) * E ≠ 0 :=
    mul_ne_zero (by norm_num) hE
  unfold meritFactor
  rw [← mul_div_assoc, div_eq_div_iff h2E h2E]
  ring

/-- Doubling the energy halves the merit factor
value. The energy value is nonzero, a hypothesis
of the theorem. -/
theorem meritFactor_double_E {n E : ℝ} (hE : E ≠ 0) :
    meritFactor n (2 * E) = meritFactor n E / 2 := by
  have h2 : (2 : ℝ) ≠ 0 := by norm_num
  have h2E : (2 : ℝ) * E ≠ 0 := mul_ne_zero h2 hE
  unfold meritFactor
  rw [div_div,
    div_eq_div_iff (mul_ne_zero h2 h2E) (mul_ne_zero h2E h2)]
  ring

end BernasconiModel

#print axioms BernasconiModel.autocorrEnergy_pos
#print axioms BernasconiModel.autocorrEnergy_zero
#print axioms BernasconiModel.autocorrEnergy_nonneg
#print axioms BernasconiModel.autocorrEnergy_swap
#print axioms BernasconiModel.autocorrEnergy_le_energy4
#print axioms BernasconiModel.autocorrEnergy4_pos
#print axioms BernasconiModel.meritFactor_pos
#print axioms BernasconiModel.meritFactor_zero_n
#print axioms BernasconiModel.meritFactor_double_n
#print axioms BernasconiModel.meritFactor_double_E
