import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Group

theorem typed_product_cover {V : Type*} [Group V]
    (D J K I : V → V) (hi : Function.Surjective I)
    (h : ∀ w, K (w⁻¹ * D w * J ((D w)⁻¹)) = w⁻¹ * I w)
    (z : V) : ∃ v u, z = (v⁻¹ * J v) * (u⁻¹ * K u) := by
  obtain ⟨w, hw⟩ := hi z
  refine ⟨(D w)⁻¹, w⁻¹ * D w * J ((D w)⁻¹), ?_⟩
  rw [h, ← hw, inv_inv]
  group

theorem typed_product_packing {V : Type*} [Group V]
    (D J K I : V → V) (hi : Function.Injective I)
    (h : ∀ w, K (w⁻¹ * D w * J ((D w)⁻¹)) = w⁻¹ * I w)
    (c : V) :
    Function.Injective (fun w : {w : V // D w * J ((D w)⁻¹) = c} =>
      (w.val⁻¹ * c)⁻¹ * K (w.val⁻¹ * c)) := by
  intro x y he
  have eq (w : {w : V // D w * J ((D w)⁻¹) = c}) :
      (w.val⁻¹ * c)⁻¹ * K (w.val⁻¹ * c) = c⁻¹ * I w := by
    have a := h w
    rw [mul_assoc, w.property] at a
    rw [a]
    group
  change (x.val⁻¹ * c)⁻¹ * K (x.val⁻¹ * c) = (y.val⁻¹ * c)⁻¹ * K (y.val⁻¹ * c) at he
  rw [eq, eq] at he
  exact Subtype.ext (hi (mul_left_cancel he))

#print axioms typed_product_cover
#print axioms typed_product_packing

theorem chart_product_cover_from_e677 {V : Type*} [Group V] (f : V ≃ V)
    (h : let op := fun (a b : V) => a * f (a⁻¹ * b)
         ∀ x y, op y (op x (op (op y x) y)) = x)
    (z : V) : ∃ v u, z = (v⁻¹ * f v) * (u⁻¹ * f u) := by
  apply typed_product_cover f f f f.symm f.symm.surjective _ z
  intro w
  have hw := h w 1
  simp only [inv_one, one_mul, mul_one] at hw
  have hv := congrArg f.symm hw
  simp only [Equiv.symm_apply_apply] at hv
  rw [← hv]
  group

#print axioms chart_product_cover_from_e677
