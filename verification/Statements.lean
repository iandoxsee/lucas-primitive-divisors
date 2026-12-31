import FirstPrimes

/-! A reader-facing check of the two eventual theorems and the pointwise
norm theorem. Restate the recurrence and conclusion without using the
library's Witness predicate. Ian Doxsee used Astra 6.3 extensively. -/
namespace Review
open FirstPrimes

def term (P Q : ℤ) : ℕ → ℤ
  | 0 => 0
  | 1 => 1
  | n+2 => P * term P Q (n+1) - Q * term P Q n

def success (P Q : ℤ) (n : ℕ) : Prop :=
  ∃ p : ℕ, p.Prime ∧ ¬ p ∣ (P^2 - 4*Q).natAbs ∧
    (∀ j : ℕ, p ∣ (term P Q j).natAbs ↔ n ∣ j) ∧
    Odd ((term P Q n).natAbs.factorization p)

theorem recurrence (P Q : ℤ) : term P Q = TargetEquivalence.W P Q := by
  funext n
  induction n using Nat.twoStepInduction with
  | zero => rfl
  | one => rfl
  | more n ih ih' =>
    rw [term.eq_3, TargetEquivalence.W.eq_3, ih, ih']

theorem signed {P Q : ℤ} (co : P.gcd Q = 1) (real : P^2 > 4*Q)
    (four : 4 ∣ Q) (sixteen : ¬16 ∣ Q) :
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → success P Q n := by
  unfold success
  simp only [recurrence]
  exact CheckSigned.eventual co real four sixteen

theorem squares {P v : ℤ} (co : P.gcd v = 1) (pos : 0 < v) (real : 2*v < |P|)
    (four : 4 ∣ v) (sixteen : ¬16 ∣ v) :
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → success P (v^2) n := by
  unfold success
  simp only [recurrence]
  exact CheckSigned.square_eventual pos four sixteen co real

theorem norm {P Q q : ℤ} {m : ℕ} (co : P.gcd Q = 1) (real : P^2 > 4*Q)
    (shape : Q = 16*q) (odd : Odd q) (hm : m > 3) (om : Odd m)
    (sf : Squarefree m) (degree : 4 ∣ m.totient)
    (support : ∃ (D : ℕ) (u : ℤ), D ∣ m ∧ Odd u ∧ |q| = (D:ℤ)*u^2)
    (extra : Q < 0 → ∃ (E : ℕ) (t : ℤ), E ∣ m ∧ Odd t ∧ P^2-4*Q = (E:ℤ)*t^2) :
    success P Q (if q%4 = 1 then m else 2*m) := by
  unfold success
  simp only [recurrence]
  exact NormSixteen.signed co real shape odd hm om sf degree support extra

#print axioms signed
#print axioms squares
#print axioms norm
#print axioms FirstPrimes.FourFamilies.all_four
#print axioms FirstPrimes.CheckSigned.sampled
#print axioms FirstPrimes.HighDigit.negative_exception
#print axioms FirstPrimes.HighDigit.real_ratio
end Review
