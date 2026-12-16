import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.Nat.Bits
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

abbrev Instance163 := (n : ℕ) × (Fin n → ℕ)

def encode163 (x : Instance163) : List (Option Bool) :=
  (List.ofFn x.2).flatMap fun a => a.bits.map some ++ [none]

def mask163 {n : ℕ} (s : Finset (Fin n)) : List Bool :=
  List.ofFn fun i : Fin n => decide (i ∈ s)

def valid163 (x : Instance163) (y : List (Bool × Bool)) : Prop :=
  ∃ I J : Finset (Fin x.1), I ≠ J ∧ (∑ i ∈ I, x.2 i) = (∑ j ∈ J, x.2 j) ∧
    y = (mask163 I).zip (mask163 J)

def wishpool_target_prop : Prop :=
  ∃ solve : Instance163 → List (Bool × Bool),
    Nonempty (Turing.TM2ComputableInPolyTime encode163 id solve) ∧
    ∀ x : Instance163, (∑ i, x.2 i) + 1 < 2 ^ x.1 → valid163 x (solve x)