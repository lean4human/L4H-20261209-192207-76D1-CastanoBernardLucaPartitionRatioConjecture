import Mathlib

open scoped BigOperators

/-- The number of unordered partitions of n with all parts in A. -/
noncomputable def CBLPartitionRatio.coefficient (A : Set ℕ) (n : ℕ) : ℕ :=
  by
  classical
  exact (Nat.Partition.restricted n (fun a => a ∈ A)).card

/-- Multiplication by 1 - X on coefficients, with zero extension at degree -1. -/
def CBLPartitionRatio.difference (f : ℕ → ℚ) (n : ℕ) : ℚ :=
  f n - (if n = 0 then 0 else f (n - 1))

/-- Multiplication by (1 - X)⁻¹ on coefficients. -/
def CBLPartitionRatio.summatory (f : ℕ → ℚ) (n : ℕ) : ℚ :=
  ∑ i ∈ Finset.range (n + 1), f i

/-- Coefficients of (1 - X)^k times the ordinary restricted partition series. -/
noncomputable def CBLPartitionRatio.coefficientAtOrder (A : Set ℕ) (k : ℤ) :
    ℕ → ℚ :=
  match k with
  | Int.ofNat m =>
    Function.iterate CBLPartitionRatio.difference m
      (fun n => (CBLPartitionRatio.coefficient A n : ℚ))
  | Int.negSucc m =>
    Function.iterate CBLPartitionRatio.summatory (m + 1)
      (fun n => (CBLPartitionRatio.coefficient A n : ℚ))

/-- The ratio p^(k+1)(n) / p^(k)(n), using the difference formula of §4. -/
noncomputable def CBLPartitionRatio.ratio (A : Set ℕ) (k : ℤ) (n : ℕ) : ℚ :=
  CBLPartitionRatio.difference (CBLPartitionRatio.coefficientAtOrder A k) n /
    CBLPartitionRatio.coefficientAtOrder A k n

/-- Bateman–Erdős deletion property P_j for nonnegative j. -/
def CBLPartitionRatio.deletionProperty (A : Set ℕ) (j : ℕ) : Prop :=
  (j : ℕ∞) < A.encard ∧
    ∀ S : Finset ℕ, S.card = j → (S : Set ℕ) ⊆ A →
      ∀ a : ℕ, (∀ b ∈ A \ (S : Set ℕ), a ∣ b) → a = 1

/-- Castaño-Bernard and Luca, Conjecture 1, for every integer order k.
The deletion hypotheses of the paper imply eventual positivity of the coefficients. -/
def wishpool_target_prop : Prop :=
  ∀ (k : ℤ) (A : Set ℕ), (∀ a ∈ A, 0 < a) →
    (∀ j : ℕ, k < (j : ℤ) → CBLPartitionRatio.deletionProperty A j) →
      ∃ N : ℕ, ∀ n ≥ N, 0 < n →
        0 < CBLPartitionRatio.coefficientAtOrder A k n →
        0 < CBLPartitionRatio.coefficientAtOrder A k (n + 1) →
        CBLPartitionRatio.ratio A k (n + 1) < CBLPartitionRatio.ratio A k n
