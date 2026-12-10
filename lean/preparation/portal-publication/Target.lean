import Mathlib

/-- Lexicographic order on finite words over the ordered alphabet false < true. -/
def ThueMorseNyldon.lexLE (u v : List Bool) : Prop :=
  u = v ∨ List.Lex (fun a b => a = false ∧ b = true) u v

/-- A nonempty word is Nyldon when it admits no sorted factorization into two
or more shorter Nyldon words. -/
def ThueMorseNyldon.isNyldon (w : List Bool) : Prop :=
  w ≠ [] ∧
    ¬ ∃ parts : List (List Bool),
      2 ≤ parts.length ∧ parts.flatten = w ∧
        parts.Pairwise ThueMorseNyldon.lexLE ∧
        ∀ p ∈ parts, ∃ _h : p.length < w.length, ThueMorseNyldon.isNyldon p
termination_by w.length
decreasing_by
  simp_wf
  assumption

/-- The Thue–Morse word with a = false and b = true, indexed from zero. -/
def ThueMorseNyldon.word (n : ℕ) : Bool :=
  (Nat.digits 2 n).sum % 2 == 1

def ThueMorseNyldon.concat (f : ℕ → List Bool) : ℕ → List Bool
  | 0 => []
  | n + 1 => ThueMorseNyldon.concat f n ++ f n

def ThueMorseNyldon.typeOne (w : ℕ → Bool) (f : ℕ → List Bool) : Prop :=
  (∀ n, ThueMorseNyldon.isNyldon (f n)) ∧
  (∀ n, ThueMorseNyldon.lexLE (f n) (f (n + 1))) ∧
  ∀ n, let prefix := ThueMorseNyldon.concat f n
       prefix = List.ofFn (fun i : Fin prefix.length => w i.val)

/-- The uniqueness question in arXiv:2507.23659v2, p. 2. -/
def wishpool_target_prop : Prop :=
  ∀ f g : ℕ → List Bool,
    ThueMorseNyldon.typeOne ThueMorseNyldon.word f →
    ThueMorseNyldon.typeOne ThueMorseNyldon.word g →
    f = g
