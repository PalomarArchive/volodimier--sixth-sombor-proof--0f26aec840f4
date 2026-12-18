module

public import Sixth

/-!
# Proofs of the fixed-order sixth Sombor statements

The definitions and theorem statements agree with the independent specification
in `Challenge.lean`. The bridge below translates the optimization formula.
The edge sum and split condition agree by definition with the proof library.
-/

@[expose] public section

noncomputable section
namespace SixthSombor
open Finset SimpleGraph

variable {V : Type} [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj]
local notation "N" => Fintype.card V

/-- Sixth Sombor index. Sum once over unordered edges, using the degrees
in the whole graph. Squaring makes the choice of endpoint order immaterial. -/
def index : ℝ :=
  ∑ e ∈ G.edgeFinset, Sym2.lift (α := V) (β := ℝ)
    ⟨fun u v => Real.pi * ((((G.degree u : ℝ)^2 - (G.degree v : ℝ)^2) /
      (Real.sqrt 2 + 2 * Real.sqrt ((G.degree u : ℝ)^2 + (G.degree v : ℝ)^2)))^2), by
        intro u v
        dsimp only
        rw [add_comm ((G.degree u : ℝ)^2), div_pow, div_pow,
          ← neg_sub ((G.degree v : ℝ)^2) ((G.degree u : ℝ)^2), neg_sq]⟩ e

/-- The score of a complete split graph on n vertices with k designated hubs.
Only edges between hubs and non-hubs contribute. -/
def value (n k : ℕ) : ℝ :=
  Real.pi * k * ((n : ℝ) - k) *
    ((((n : ℝ) - 1)^2 - (k : ℝ)^2) /
      (Real.sqrt 2 + 2 * Real.sqrt (((n : ℝ) - 1)^2 + (k : ℝ)^2)))^2

/-- The optimization is over the integers 1 through n−1. -/
def optimal (n k : ℕ) : Prop :=
  1 ≤ k ∧ k < n ∧ ∀ j : ℕ, 1 ≤ j → j < n → value n j ≤ value n k

/-- The hubs form a clique joined to all remaining vertices, which form
an independent set. -/
def splitWith (H : Finset V) : Prop :=
  ∀ u v : V, G.Adj u v ↔ u ≠ v ∧ (u ∈ H ∨ v ∈ H)

private theorem optimal_iff (n k : ℕ) : optimal n k ↔ Sixth.Best n k := by
  have he (j : ℕ) : value n j = Sixth.value n j := (Sixth.value_formula _ _).symm
  simp only [optimal, he, Sixth.best_iff]

/-- For every n ≥ 3 precisely one hub count maximizes the formula. -/
theorem unique_hub_count (n : ℕ) (hn : 3 ≤ n) : ∃! k, optimal n k := by
  simp only [optimal_iff]
  exact Sixth.unique_best hn

/-- For n ≥ 3 the index of any simple graph, even a disconnected one,
is at most the optimal value. Equality holds exactly for the complete
split graphs with the optimal number of hubs. -/
theorem maximum (hn : 3 ≤ N) {k : ℕ} (hk : optimal N k) :
    index G ≤ value N k ∧
    (index G = value N k ↔ ∃ H : Finset V, H.card = k ∧ splitWith G H) := by
  classical
  have he : value N k = Sixth.value N k := (Sixth.value_formula _ _).symm
  rw [he]
  exact Sixth.maximum G hn ((optimal_iff _ _).mp hk)

/-- On every vertex set of size n ≥ 3 a connected complete split graph
realizes the optimal value and has the specified number of hubs. -/
theorem attained (V : Type) [Fintype V] (_hn : 3 ≤ Fintype.card V)
    {k : ℕ} (hk : optimal (Fintype.card V) k) :
    ∃ (K : SimpleGraph V) (_ : DecidableRel K.Adj), K.Connected ∧
      index K = value (Fintype.card V) k ∧
      ∃ H : Finset V, H.card = k ∧ splitWith K H := by
  classical
  obtain ⟨H, hh, hc, he⟩ := Sixth.attained V ((optimal_iff _ _).mp hk)
  refine ⟨Sixth.splitGraph H, inferInstance, hc, ?_, H, hh, Sixth.splitGraph_isSplit H⟩
  exact he.trans (Sixth.value_formula _ _)

/-- For n ≥ 3 any two graphs of order n that each score at least as
high as every connected graph on their own vertex set are isomorphic. -/
theorem unique_maximizer {W : Type} [Fintype W] (K : SimpleGraph W) [DecidableRel K.Adj]
    (hn : 3 ≤ N) (he : N = Fintype.card W)
    (hg : ∀ (L : SimpleGraph V) [DecidableRel L.Adj], L.Connected → index L ≤ index G)
    (hk : ∀ (L : SimpleGraph W) [DecidableRel L.Adj], L.Connected → index L ≤ index K) :
    Nonempty (G ≃g K) := by
  classical
  exact Sixth.unique_maximizer G K hn he hg hk

/-- On a connected graph the index is nonnegative, with equality precisely
when all degrees are equal. -/
theorem minimum (hc : G.Connected) :
    0 ≤ index G ∧ (index G = 0 ↔ ∀ u v : V, G.degree u = G.degree v) := by
  exact Sixth.minimum G hc

/-- A connected graph of index zero exists on every nonempty finite vertex set. -/
theorem attained_minimum (V : Type) [Fintype V] [Nonempty V] :
    ∃ (K : SimpleGraph V) (_ : DecidableRel K.Adj), K.Connected ∧ index K = 0 := by
  classical
  exact ⟨Sixth.splitGraph univ, inferInstance, Sixth.attained_minimum V⟩

/-- On at most two vertices all simple graphs have index zero. -/
theorem small_order (hn : N ≤ 2) : index G = 0 := by
  exact Sixth.small_order G hn

end SixthSombor
