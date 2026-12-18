module

public import Mathlib.Combinatorics.SimpleGraph.Acyclic
public import Mathlib.Combinatorics.SimpleGraph.DegreeSum
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.GCongr
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Contrapose
public import Mathlib.Tactic.Bound
public import Mathlib.Tactic.FinCases

@[expose] public section

noncomputable section
namespace Sixth
open Finset SimpleGraph

def F (a b : ℝ) : ℝ := ((a^2 - b^2) / (Real.sqrt 2 + 2 * Real.sqrt (a^2 + b^2)))^2
def Q (D x : ℝ) : ℝ := F x D
def g (D x : ℝ) : ℝ := x * Q D x
def candidate (n j : ℕ) : ℝ := ((n : ℝ) - j) * g ((n : ℝ) - 1) j

def Best (n j : ℕ) : Prop :=
  1 ≤ j ∧ j < n ∧ ∀ i : ℕ, 1 ≤ i → i < n → candidate n i ≤ candidate n j

variable {V : Type} [Fintype V] [DecidableEq V]
variable (G : SimpleGraph V) [DecidableRel G.Adj]

def score : ℝ :=
  (∑ v : V, ∑ w ∈ G.neighborFinset v, F (G.degree v) (G.degree w)) / 2

def IsSplit (H : Finset V) : Prop :=
  ∀ v w : V, G.Adj v w ↔ v ≠ w ∧ (v ∈ H ∨ w ∈ H)

def flow (v w : V) : ℤ :=
  if G.Adj v w then
    if G.degree v < G.degree w then 1 else if G.degree w < G.degree v then -1 else 0
  else 0

def bal (v : V) : ℤ := ∑ w : V, flow G v w

def pos : Finset V := univ.filter (fun v => 0 < bal G v)

end Sixth
