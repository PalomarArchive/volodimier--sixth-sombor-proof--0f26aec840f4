module

public import Sixth.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

@[expose] public section

noncomputable section
namespace Sixth
open Finset SimpleGraph

variable {V : Type} [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj]

/-- The sixth Sombor weight of an unordered edge. Swapping the two endpoint
    degrees negates the numerator and leaves its square unchanged. -/
def edgeWeight : Sym2 V → ℝ :=
  Sym2.lift ⟨fun v w => Real.pi * F (G.degree v) (G.degree w), by
    intro v w
    dsimp only [F]
    rw [add_comm ((G.degree v : ℝ) ^ 2), div_pow, div_pow,
      ← neg_sub ((G.degree w : ℝ) ^ 2) ((G.degree v : ℝ) ^ 2), neg_sq]⟩

/-- Sixth Sombor index as in Tang, Li and Deng, equation (1).
    Each unordered edge contributes once, with the factor π included. -/
def SO6 : ℝ := ∑ e ∈ G.edgeFinset, edgeWeight G e

/-- Group directed incidences first by their starting vertex and then by
    their underlying unordered edge. Every edge has two orientations. -/
private theorem double_count (weight : Sym2 V → ℝ) :
    (∑ v : V, ∑ w ∈ G.neighborFinset v, weight s(v, w)) =
      2 * ∑ e ∈ G.edgeFinset, weight e := by
  classical
  calc
    _ = ∑ d : G.Dart, weight d.edge := by
      rw [← sum_fiberwise univ (fun d : G.Dart => d.fst)]
      apply sum_congr rfl
      intro v _
      rw [G.dart_fst_fiber v, sum_image (G.dartOfNeighborSet_injective v).injOn,
        sum_subtype (p := fun w => w ∈ G.neighborSet v) _ (fun w => G.mem_neighborFinset v w)]
      rfl
    _ = _ := by
      rw [← sum_fiberwise_of_maps_to' (g := fun d : G.Dart => d.edge)
        (t := G.edgeFinset) (fun d _ => mem_edgeFinset.mpr d.edge_mem) weight, mul_sum]
      apply sum_congr rfl
      intro e he
      rw [sum_const, G.dart_edge_fiber_card e (mem_edgeFinset.mp he)]
      simp [nsmul_eq_mul]

/-- The normalized score and the original index differ only by π. -/
theorem SO6_eq : SO6 G = Real.pi * score G := by
  unfold SO6 score
  rw [← mul_div_assoc, eq_div_iff (by norm_num : (2 : ℝ) ≠ 0), mul_comm _ (2 : ℝ),
    ← double_count G (edgeWeight G)]
  simp only [edgeWeight, Sym2.lift_mk, mul_sum]

end Sixth
