import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Subgraph
import Mathlib.Combinatorics.SimpleGraph.Star
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.IntermediateValue

open SimpleGraph
open scoped BigOperators

private noncomputable def CooperDuTarget.edgeCount {n : ℕ} {G : SimpleGraph (Fin n)}
    (H : G.Subgraph) : ℕ := by
  classical
  exact H.edgeSet.toFinset.card

private def CooperDuTarget.SpanningCount {n k : ℕ} (G : SimpleGraph (Fin n)) (t : Fin k → Fin n)
    (e : ℕ) : Prop :=
  ∃ H : G.Subgraph, H.Connected ∧ (∀ a, t a ∈ H.verts) ∧ CooperDuTarget.edgeCount H = e

private theorem CooperDuTarget.exists_spanning_count {n k : ℕ} {G : SimpleGraph (Fin n)}
    (hG : G.Connected) (t : Fin k → Fin n) : ∃ e, CooperDuTarget.SpanningCount G t e :=
  ⟨_, ⊤, ⟨Subgraph.topIso.connected_iff.mpr hG⟩, fun _ => Set.mem_univ _, rfl⟩

/-- The minimum number of edges in a connected subgraph containing every tuple entry. -/
noncomputable def CooperDuTarget.steinerEntry {n k : ℕ} {G : SimpleGraph (Fin n)}
    (hG : G.Connected) (t : Fin k → Fin n) : ℕ := by
  classical
  exact Nat.find (CooperDuTarget.exists_spanning_count hG t)

/-- The multilinear form whose entries are the Steiner distances of the tuples. -/
noncomputable def CooperDuTarget.steinerForm {n k : ℕ} {G : SimpleGraph (Fin n)}
    (hG : G.Connected) (z : Fin k → Fin n → ℝ) : ℝ :=
  ∑ t : Fin k → Fin n, (CooperDuTarget.steinerEntry hG t : ℝ) * ∏ a, z a (t a)

/-- Reflection through the span of the all-ones vector. -/
noncomputable def CooperDuTarget.reflect {n : ℕ} (x : Fin n → ℝ) (i : Fin n) : ℝ :=
  2 * (∑ j, x j) / n - x i

/-- The order-`m + 2` contraction at first-slot basis vector `e_i`. -/
noncomputable def CooperDuTarget.reflectedRow {n : ℕ} {G : SimpleGraph (Fin n)} (hG : G.Connected)
    (m : ℕ) (x : Fin n → ℝ) (i : Fin n) : ℝ :=
  CooperDuTarget.steinerForm hG
    (Fin.cons (fun j => if j = i then 1 else 0) (Fin.snoc (fun _ : Fin m => x) (CooperDuTarget.reflect x)))

/-- A real H-eigenpair for the order-`m + 2` tensor with reflection in the last slot. -/
def CooperDuTarget.IsHEigenpair {n : ℕ} {G : SimpleGraph (Fin n)} (hG : G.Connected)
    (m : ℕ) (x : Fin n → ℝ) (lam : ℝ) : Prop :=
  x ≠ 0 ∧ ∀ i, CooperDuTarget.reflectedRow hG m x i = lam * x i ^ (m + 1)

/-- The proposed H-eigenvalue positivity at every even order at least four. -/
def wishpool_target_prop : Prop :=
  ∀ (n k : ℕ), 3 ≤ n → 4 ≤ k → Even k →
    ∀ (G : SimpleGraph (Fin n)) (hG : G.IsTree) (x : Fin n → ℝ) (lam : ℝ),
      CooperDuTarget.IsHEigenpair hG.connected (k - 2) x lam → 0 < lam
