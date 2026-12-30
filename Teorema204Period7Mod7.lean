import Mathlib.Data.ZMod.Basic

/-!
# Teorema #204 de MILO (`period7`)
Extracto puro de `FORMAL_N3/Codigo01_MILO661_Bloque1_Mod7_Normas_Barrera.lean` (línea 92).
-/

namespace MILO.Codigo01.Bloque1

abbrev G (R : Type) := R × R

def gm {R : Type} [CommRing R] (z w : G R) : G R :=
  (z.1 * w.1 - z.2 * w.2, z.1 * w.2 + z.2 * w.1)

def gn {R : Type} [CommRing R] (z : G R) : G R :=
  (-z.1, -z.2)

def gp {R : Type} [CommRing R] (z : G R) : Nat → G R
  | 0 => (1, 0)
  | n + 1 => gm (gp z n) z

def h5_7 : G (ZMod 7) := (0, 1)
def h17_7 : G (ZMod 7) := (0, 6)

/-- Teorema #204 de MILO (`period7`). -/
theorem period7 : gp h5_7 2 = (-1, 0) ∧ gp h5_7 4 = (1, 0) := by decide

end MILO.Codigo01.Bloque1
