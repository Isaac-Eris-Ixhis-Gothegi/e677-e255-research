import Mathlib.Logic.Basic

def E677 (op : M → M → M) : Prop :=
  ∀ x y, op y (op x (op (op y x) y)) = x

theorem replaceInterior {M : Type*} (old new : M → M → M) (B : M → Prop)
    (E : E677 old)
    (closed : ∀ a b, B a → B b → B (old a b))
    (mixedL : ∀ a b, B a → ¬ B b → ¬ B (old a b))
    (mixedR : ∀ a b, ¬ B a → B b → ¬ B (old a b))
    (same : ∀ a b, (¬ B a ∨ ¬ B b) → new a b = old a b)
    (inside : ∀ x y, B x → B y →
      new y (new x (new (new y x) y)) = x) :
    E677 new := by
  intro x y
  by_cases hx : B x
  · by_cases hy : B y
    · exact inside x y hx hy
    · have ha := mixedR y x hy hx
      have hb : ¬ B (old (old y x) y) := by
        intro hb
        have hc := closed x _ hx hb
        have hd := mixedR y _ hy hc
        exact hd ((E x y).symm ▸ hx)
      rw [same y x (.inl hy), same (old y x) y (.inr hy),
        same x _ (.inr hb), same y _ (.inl hy)]
      exact E x y
  · by_cases hy : B y
    · have ha := mixedL y x hy hx
      have hb := mixedR (old y x) y ha hy
      have hc : ¬ B (old x (old (old y x) y)) := by
        intro hc
        exact hx ((E x y) ▸ closed y _ hy hc)
      rw [same y x (.inr hx), same (old y x) y (.inl ha),
        same x _ (.inl hx), same y _ (.inr hc)]
      exact E x y
    · rw [same y x (.inl hy), same (old y x) y (.inr hy),
        same x _ (.inl hx), same y _ (.inl hy)]
      exact E x y

theorem outsideE255Unchanged {M : Type*} (old new : M → M → M) (B : M → Prop)
    (same : ∀ a b, (¬ B a ∨ ¬ B b) → new a b = old a b)
    (x : M) (hx : ¬ B x) :
    new (new (new x x) x) x = old (old (old x x) x) x := by
  simp only [fun a => same a x (.inr hx)]

#print axioms replaceInterior
#print axioms outsideE255Unchanged
