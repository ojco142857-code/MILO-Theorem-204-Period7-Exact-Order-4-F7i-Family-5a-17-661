import Teorema204Period7Mod7
import Mathlib.Tactic.Ring

namespace Teorema204Period7Mod7Verificado

open MILO.Codigo01.Bloque1

/-- Teorema #204 (`period7`): `h5_7^2 = (-1, 0)` y `h5_7^4 = (1, 0)` en `(ZMod 7)[i]`. -/
theorem teorema_204_period7 : gp h5_7 2 = (-1, 0) ∧ gp h5_7 4 = (1, 0) :=
  MILO.Codigo01.Bloque1.period7

/-- Motor 1: órbita completa de orden exacto `4` de `h5_7 = (0, 1)` en `(ZMod 7)[i]`. -/
theorem motor1_orbita_orden_4 :
    gp h5_7 0 = (1, 0) ∧ gp h5_7 1 = (0, 1) ∧ gp h5_7 2 = (-1, 0) ∧
    gp h5_7 3 = (0, -1) ∧ gp h5_7 4 = (1, 0) ∧
    gp h5_7 1 ≠ (1, 0) ∧ gp h5_7 2 ≠ (1, 0) := by
  decide

private theorem gm_assoc {R : Type} [CommRing R] (a b c : G R) :
    gm (gm a b) c = gm a (gm b c) := by
  rcases a with ⟨a1, a2⟩; rcases b with ⟨b1, b2⟩; rcases c with ⟨c1, c2⟩
  simp only [gm, Prod.mk.injEq]
  constructor <;> ring

private theorem gm_one_left {R : Type} [CommRing R] (a : G R) : gm (1, 0) a = a := by
  rcases a with ⟨a1, a2⟩
  simp [gm]

private theorem gp_add {R : Type} [CommRing R] (z : G R) (a b : Nat) :
    gp z (a + b) = gm (gp z a) (gp z b) := by
  induction b with
  | zero =>
    rcases gp z a with ⟨u, v⟩
    simp [gp, gm]
  | succ k ih =>
    rw [Nat.add_succ, gp, ih, gp, gm_assoc]

private theorem gp_mul {R : Type} [CommRing R] (z : G R) (a b : Nat) :
    gp z (a * b) = gp (gp z a) b := by
  induction b with
  | zero => simp [gp]
  | succ k ih => rw [Nat.mul_succ, gp_add, ih, gp]

/-- Motor 2: reducción periódica universal `∀ a : ℕ, gp h5_7 a = gp h5_7 (a % 4)`. -/
theorem motor2_reduccion_fase_mod4 (a : Nat) : gp h5_7 a = gp h5_7 (a % 4) := by
  have hdiv : a = 4 * (a / 4) + a % 4 := (Nat.div_add_mod a 4).symm
  conv_lhs => rw [hdiv]
  rw [gp_add, gp_mul, teorema_204_period7.2]
  have hone : ∀ k : Nat, gp ((1 : ZMod 7), (0 : ZMod 7)) k = (1, 0) := by
    intro k; induction k with
    | zero => rfl
    | succ m ihm => rw [gp, ihm]; decide
  rw [hone, gm_one_left]

/-- Motor 3: reducción con signo módulo `2`: `gp h5_7 a = ± gp h5_7 (a % 2)`. -/
theorem motor3_reduccion_con_signo_mod2 (a : Nat) :
    gp h5_7 a = gp h5_7 (a % 2) ∨ gp h5_7 a = gn (gp h5_7 (a % 2)) := by
  rw [motor2_reduccion_fase_mod4 a]
  have h : a % 4 = a % 2 ∨ a % 4 = a % 2 + 2 := by omega
  rcases h with h | h
  · exact Or.inl (congrArg (gp h5_7) h)
  · right
    rw [h, gp_add, teorema_204_period7.1]
    rcases gp h5_7 (a % 2) with ⟨u, v⟩
    simp [gm, gn]

/-- Motor 4: dualidad con `h17_7 = (0, 6) = -h5_7` (inverso multiplicativo y mismo período `4`). -/
theorem motor4_dualidad_h17_7 :
    gm h5_7 h17_7 = (1, 0) ∧ gp h17_7 2 = (-1, 0) ∧ gp h17_7 4 = (1, 0) := by
  decide

/-- Teorema Maestro #204. -/
theorem teorema_maestro_204 :
    (gp h5_7 2 = (-1, 0) ∧ gp h5_7 4 = (1, 0)) ∧
    (∀ a : Nat, gp h5_7 a = gp h5_7 (a % 4)) ∧
    (∀ a : Nat, gp h5_7 a = gp h5_7 (a % 2) ∨ gp h5_7 a = gn (gp h5_7 (a % 2))) ∧
    (gm h5_7 h17_7 = (1, 0) ∧ gp h17_7 4 = (1, 0)) :=
  ⟨teorema_204_period7, motor2_reduccion_fase_mod4, motor3_reduccion_con_signo_mod2,
   ⟨motor4_dualidad_h17_7.1, motor4_dualidad_h17_7.2.2⟩⟩

#print axioms teorema_204_period7
#print axioms motor1_orbita_orden_4
#print axioms motor2_reduccion_fase_mod4
#print axioms motor3_reduccion_con_signo_mod2
#print axioms motor4_dualidad_h17_7
#print axioms teorema_maestro_204

end Teorema204Period7Mod7Verificado
