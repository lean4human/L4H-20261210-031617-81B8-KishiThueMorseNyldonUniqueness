-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S1.Words.Nyldon.InfiniteUniqueness

open D5.S1.Words.Nyldon.InfiniteUniqueness

private theorem frozenLexLE_iff (u v : List Bool) :
    ThueMorseNyldon.lexLE u v ↔ u ≤ v := by
  have hrel : (fun a b : Bool => a = false ∧ b = true) =
      (fun a b : Bool => a < b) := by
    funext a b
    apply propext
    cases a <;> cases b <;> decide
  rw [ThueMorseNyldon.lexLE, hrel, le_iff_lt_or_eq]
  change (u = v ∨ List.Lex (· < ·) u v) ↔ (List.Lex (· < ·) u v ∨ u = v)
  exact or_comm

/-- Strict shortness already rules out a factorization with fewer than two parts. -/
private theorem frozenFactorCount {w : List Bool} {parts : List (List Bool)}
    (hw : w ≠ []) (hflat : parts.flatten = w)
    (hshort : ∀ p ∈ parts, p.length < w.length) : 2 ≤ parts.length := by
  cases parts with
  | nil =>
    exact (hw (by simpa using hflat.symm)).elim
  | cons p tail =>
    cases tail with
    | nil =>
      have he : p = w := by simpa using hflat
      have hp := hshort p (by simp)
      rw [he] at hp
      exact (lt_irrefl w.length hp).elim
    | cons q rest =>
      simp

private theorem frozenIsNyldon_iff (w : List Bool) :
    ThueMorseNyldon.isNyldon w ↔ IsNyldon w := by
  have all (n : ℕ) :
      ∀ v : List Bool, v.length = n → (ThueMorseNyldon.isNyldon v ↔ IsNyldon v) := by
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro v hv
      rw [ThueMorseNyldon.isNyldon, IsNyldon]
      constructor
      · rintro ⟨hne, hnot⟩
        refine ⟨hne, ?_⟩
        rintro ⟨parts, hflat, hsorted, hparts⟩
        apply hnot
        refine ⟨parts, frozenFactorCount hne hflat (fun p hp => (hparts p hp).choose),
          hflat, hsorted.imp (fun {_ _} h => (frozenLexLE_iff _ _).mpr h), ?_⟩
        intro p hp
        obtain ⟨hshort, hnyldon⟩ := hparts p hp
        have hlt : p.length < n := by simpa only [← hv] using hshort
        exact ⟨hshort, (ih p.length hlt p rfl).mpr hnyldon⟩
      · rintro ⟨hne, hnot⟩
        refine ⟨hne, ?_⟩
        rintro ⟨parts, _, hflat, hsorted, hparts⟩
        apply hnot
        refine ⟨parts, hflat, hsorted.imp (fun {_ _} h => (frozenLexLE_iff _ _).mp h), ?_⟩
        intro p hp
        obtain ⟨hshort, hnyldon⟩ := hparts p hp
        have hlt : p.length < n := by simpa only [← hv] using hshort
        exact ⟨hshort, (ih p.length hlt p rfl).mp hnyldon⟩
  exact all w.length w rfl

private theorem frozenConcat_eq (f : ℕ → List Bool) (n : ℕ) :
    (List.ofFn fun i : Fin n => f i.val).flatten = ThueMorseNyldon.concat f n := by
  induction n with
  | zero => simp [ThueMorseNyldon.concat]
  | succ n ih =>
    rw [List.ofFn_succ', List.concat_eq_append, List.flatten_append]
    simpa only [Fin.val_castSucc, Fin.val_last, List.flatten_cons, List.flatten_nil,
      List.append_nil, ThueMorseNyldon.concat, ih]

private theorem frozenConcat_length (f : ℕ → List Bool) (n : ℕ) :
    (ThueMorseNyldon.concat f n).length = cuts 0 f n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [ThueMorseNyldon.concat, List.length_append, cuts, ih]

private theorem frozenTypeOne {f : ℕ → List Bool}
    (hf : ThueMorseNyldon.typeOne ThueMorseNyldon.word f) :
    TypeOne ThueMorseNyldon.word 0 f := by
  refine ⟨fun n => (frozenIsNyldon_iff _).mp (hf.1 n),
    fun n => (frozenLexLE_iff _ _).mp (hf.2.1 n), ?_⟩
  intro n
  change (List.ofFn fun i : Fin n => f i.val).flatten =
    block ThueMorseNyldon.word 0 (cuts 0 f n - 0)
  rw [frozenConcat_eq, Nat.sub_zero, ← frozenConcat_length f n, block]
  simpa only [Nat.zero_add] using hf.2.2 n

theorem wishpool_solution : wishpool_target_prop := by
  intro f g hf hg
  exact typeOne_unique (frozenTypeOne hf) (frozenTypeOne hg)
