import Teorema789Cuartica153

namespace Teorema789Cuartica153Verificado

open CuadradosMagicos3x3.Nivel3.Seccion8_43.Sistema153

/-- Teorema #789 (`no_solucion_cuartica_153`): descenso infinito de Fermat en `b^2 = v^4 - 42 u^2 v^2 + 16 u^4`. -/
theorem teorema_789_no_solucion_cuartica_153 :
    ∀ u : ℕ, ∀ v : ℕ, ∀ b : ℤ,
      0 < u → v % 2 = 1 → Nat.Coprime u v →
      b ^ 2 = (v : ℤ) ^ 4 - 42 * (u : ℤ) ^ 2 * (v : ℤ) ^ 2 + 16 * (u : ℤ) ^ 4 →
      False :=
  CuadradosMagicos3x3.Nivel3.Seccion8_43.Sistema153.no_solucion_cuartica_153

/-- Motor 1: identidad maestra de completación de cuadrados del descenso (`u = 2w`). -/
theorem motor1_identidad_completacion_cuadrados (v w : ℤ) :
    (v ^ 2 - 84 * w ^ 2) ^ 2 - (v ^ 4 - 42 * (2 * w) ^ 2 * v ^ 2 + 16 * (2 * w) ^ 4) =
      17 * 400 * w ^ 4 := by
  ring

/-- Motor 2: discriminante exacto `(-42)^2 - 4 * 1 * 16 = 1700 = 17 * 10^2` que origina el factor `17` y `10`. -/
theorem motor2_discriminante_cuartica :
    ((-42 : ℤ) ^ 2 - 4 * 1 * 16 = 1700) ∧ (1700 = 17 * 10 ^ 2) := by
  norm_num

/-- Motor 3: necesidad de las hipótesis `0 < u` y `v % 2 = 1` mediante las soluciones frontera
    `(u = 0, v = 1, b = 1)` y `(u = 1, v = 0, b = 4)`. -/
theorem motor3_soluciones_triviales_frontera :
    ((1 : ℤ) ^ 2 = (1 : ℤ) ^ 4 - 42 * (0 : ℤ) ^ 2 * (1 : ℤ) ^ 2 + 16 * (0 : ℤ) ^ 4) ∧
    ((4 : ℤ) ^ 2 = (0 : ℤ) ^ 4 - 42 * (1 : ℤ) ^ 2 * (0 : ℤ) ^ 2 + 16 * (1 : ℤ) ^ 4) := by
  norm_num

/-- Motor 4: imposibilidad de toda solución con `u > 0`, `v` impar y `Nat.Coprime u v` en forma positiva `0 < b^2` o `b = 0`. -/
theorem motor4_ausencia_raices_racionales_cuartica (u v : ℕ) (b : ℤ)
    (hu : 0 < u) (hv : v % 2 = 1) (hcop : Nat.Coprime u v) :
    b ^ 2 ≠ (v : ℤ) ^ 4 - 42 * (u : ℤ) ^ 2 * (v : ℤ) ^ 2 + 16 * (u : ℤ) ^ 4 :=
  fun h => teorema_789_no_solucion_cuartica_153 u v b hu hv hcop h

/-- Teorema Maestro #789. -/
theorem teorema_maestro_789 :
    (∀ u v : ℕ, ∀ b : ℤ, 0 < u → v % 2 = 1 → Nat.Coprime u v →
      b ^ 2 = (v : ℤ) ^ 4 - 42 * (u : ℤ) ^ 2 * (v : ℤ) ^ 2 + 16 * (u : ℤ) ^ 4 → False) ∧
    (∀ v w : ℤ, (v ^ 2 - 84 * w ^ 2) ^ 2 - (v ^ 4 - 42 * (2 * w) ^ 2 * v ^ 2 + 16 * (2 * w) ^ 4) =
      17 * 400 * w ^ 4) ∧
    (((-42 : ℤ) ^ 2 - 4 * 1 * 16 = 1700) ∧ (1700 = 17 * 10 ^ 2)) :=
  ⟨teorema_789_no_solucion_cuartica_153, motor1_identidad_completacion_cuadrados, motor2_discriminante_cuartica⟩

#print axioms teorema_789_no_solucion_cuartica_153
#print axioms motor1_identidad_completacion_cuadrados
#print axioms motor2_discriminante_cuartica
#print axioms motor3_soluciones_triviales_frontera
#print axioms motor4_ausencia_raices_racionales_cuartica
#print axioms teorema_maestro_789

end Teorema789Cuartica153Verificado
