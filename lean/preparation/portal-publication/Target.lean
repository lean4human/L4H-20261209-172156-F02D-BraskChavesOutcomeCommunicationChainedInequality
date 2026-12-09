import Mathlib

open Finset
open scoped BigOperators

/-- Nonnegative normalized hidden weights and conditional response probabilities. -/
def BraskChaves.IsCODModel {n : ℕ} {α : Type} [Fintype α] (w : α → ℝ)
    (alice : Fin n → α → Fin 2 → ℝ) (bob : Fin n → α → Fin 2 → Fin 2 → ℝ) : Prop :=
  (∀ l, 0 ≤ w l) ∧ (∑ l, w l) = 1 ∧
  (∀ x l a, 0 ≤ alice x l a) ∧ (∀ x l, ∑ a, alice x l a = 1) ∧
  (∀ y l a b, 0 ≤ bob y l a b) ∧ (∀ y l a, ∑ b, bob y l a b = 1)

/-- The COD factorization: Bob receives Alice's raw output. -/
noncomputable def BraskChaves.codBehaviour {n : ℕ} {α : Type} [Fintype α] (w : α → ℝ)
    (alice : Fin n → α → Fin 2 → ℝ) (bob : Fin n → α → Fin 2 → Fin 2 → ℝ)
    (x y : Fin n) (a b : Fin 2) : ℝ :=
  ∑ l, w l * alice x l a * bob y l a b

/-- Source input `x.val + 1` is even exactly when this binary output is flipped. -/
def BraskChaves.relabel {n : ℕ} (x : Fin n) (a : Fin 2) : Fin 2 :=
  if x.val % 2 = 0 then a else a.rev

/-- Equation (25). The two index predicates select the consecutive pairs and the closing
pair `(0, n - 1)`; all outcome events are summed explicitly after Alice's relabelling. -/
noncomputable def BraskChaves.chainedValue (n : ℕ) (p : Fin n → Fin n → Fin 2 → Fin 2 → ℝ) : ℝ :=
  (∑ x, ∑ c : Fin 2, ∑ b : Fin 2, if c ≠ b then p x x (BraskChaves.relabel x c) b else 0) +
  (∑ x, ∑ y, if x.val = y.val + 1 then
    ∑ c : Fin 2, ∑ b : Fin 2, if c ≠ b then p x y (BraskChaves.relabel x c) b else 0 else 0) +
  ∑ x, ∑ y, if x.val = 0 ∧ y.val + 1 = n then
    ∑ c : Fin 2, ∑ b : Fin 2, if c = b then p x y (BraskChaves.relabel x c) b else 0 else 0

/-- The relabelled chained inequality for every odd number of inputs and every finite COD
model, including arbitrary stochastic responses and zero hidden-variable weights. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, Odd n → ∀ (α : Type) [Fintype α] (w : α → ℝ)
    (alice : Fin n → α → Fin 2 → ℝ) (bob : Fin n → α → Fin 2 → Fin 2 → ℝ),
    BraskChaves.IsCODModel w alice bob → 1 ≤ BraskChaves.chainedValue n (BraskChaves.codBehaviour w alice bob)
