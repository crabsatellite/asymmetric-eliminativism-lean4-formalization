import Std

namespace CountRules

def Rising (n : Nat) (R : Nat → Prop) : Prop :=
  ∀ k l, k ≤ l → l ≤ n → R k → R l

def Reverses (n : Nat) (R : Nat → Prop) : Prop :=
  ∀ k, k ≤ n → (R (n-k) ↔ ¬ R k)

def RespectsEnds (n : Nat) (R : Nat → Prop) : Prop := ¬ R 0 ∧ R n

theorem mixed_count (n k : Nat) (hk : 0 < k) (hl : k < n) :
    ∃ R S : Nat → Prop, Rising n R ∧ RespectsEnds n R ∧
      Rising n S ∧ RespectsEnds n S ∧ R k ∧ ¬ S k := by
  refine ⟨fun i => 0 < i, fun i => n ≤ i, ?_, ?_, ?_, ?_, hk, ?_⟩
  · intro i j hij _ h
    exact Nat.lt_of_lt_of_le h hij
  · show ¬ (0 < 0) ∧ 0 < n
    omega
  · intro i j hij _ h
    exact Nat.le_trans h hij
  · show ¬ (n ≤ 0) ∧ n ≤ n
    omega
  · show ¬ (n ≤ k)
    omega

theorem odd_count (m : Nat) (R : Nat → Prop) :
    (Rising (2*m+1) R ∧ Reverses (2*m+1) R) ↔
      ∀ k, k ≤ 2*m+1 → (R k ↔ m < k) := by
  constructor
  · rintro ⟨inc,rev⟩
    have small (k : Nat) (h : k ≤ m) : ¬ R k := by
      intro yes
      have opp := inc k (2*m+1-k) (by omega) (by omega) yes
      exact (rev k (by omega)).mp opp yes
    intro k hk
    constructor
    · intro yes
      exact Nat.lt_of_not_ge (fun h => small k h yes)
    · intro big
      have hno := small (2*m+1-k) (by omega)
      have h := (rev (2*m+1-k) (by omega)).mpr hno
      rwa [show 2*m+1-(2*m+1-k)=k by omega] at h
  · intro unique
    constructor
    · intro k l h hl hk
      exact (unique l hl).mpr (Nat.lt_of_lt_of_le ((unique k (by omega)).mp hk) h)
    · intro k hk
      rw [unique (2*m+1-k) (by omega), unique k hk]
      omega

theorem tied_count (m : Nat) (R : Nat → Prop) : ¬ Reverses (2*m) R := by
  intro rev
  have h := rev m (by omega)
  rw [show 2*m-m=m by omega] at h
  have no : ¬ R m := fun y => h.mp y y
  exact no (h.mpr no)

theorem same_actions {X C A : Type} (f : X → C) :
    (∀ d : X → C → A, ∃ g : X → A, ∀ x, g x = d x (f x)) ∧
    (∀ g : X → A, ∃ d : X → C → A, ∀ x, g x = d x (f x)) := by
  exact ⟨fun d => ⟨fun x => d x (f x), fun _ => rfl⟩,
         fun g => ⟨fun x _ => g x, fun _ => rfl⟩⟩

end CountRules
