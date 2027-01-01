import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Topology.Instances.Real.Lemmas

def plane46940 {V : Type} (G : SimpleGraph V) : Prop :=
  ∃ (p : V → ℝ × ℝ) (a : V → V → ℝ → ℝ × ℝ), Function.Injective p ∧
    (∀ u v, G.Adj u v →
      ContinuousOn (a u v) (Set.Icc 0 1) ∧ Set.InjOn (a u v) (Set.Icc 0 1) ∧
      a u v 0 = p u ∧ a u v 1 = p v ∧
      ∀ t ∈ Set.Ioo (0 : ℝ) 1, ∀ w, a u v t ≠ p w) ∧
    ∀ u v x y, G.Adj u v → G.Adj x y →
      ∀ s ∈ Set.Ioo (0 : ℝ) 1, ∀ t ∈ Set.Ioo (0 : ℝ) 1,
      a u v s = a x y t → (u = x ∧ v = y) ∨ (u = y ∧ v = x)

def proper46940 {V : Type} (G : SimpleGraph V) (c : V → ℕ) : Prop :=
  ∀ u v, G.Adj u v → c u ≠ c v

def acyclic46940 {V : Type} (G : SimpleGraph V) (c : V → ℕ) : Prop :=
  proper46940 G c ∧ ∀ i j : ℕ, (G.induce {v | c v = i ∨ c v = j}).IsAcyclic

def lists46940 {V : Type} (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∀ L : V → Finset ℕ, (∀ v, (L v).card = k) →
    ∃ c : V → ℕ, (∀ v, c v ∈ L v) ∧ acyclic46940 G c

def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V), plane46940 G → lists46940 G 7
