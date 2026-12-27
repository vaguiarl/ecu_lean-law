# Depurando las Leyes Laborales: Tradujimos los 663 Artículos del Código del Trabajo del Ecuador a Lean 4 — y Encontramos Hasta $1,073 Millones al Año en Errores de Código

*Por Víctor Aguiar, Hugo Aguiar y Cindy Aguiar*

> **Explora la Formalización en Vivo y el Paper Completo:**
> - **Explorador Interactivo Online en Lean 4 (Los 663 Artículos):** [vaguiarl.github.io/ecu_lean-law](https://vaguiarl.github.io/ecu_lean-law/)
> - **Repositorio Abierto en GitHub (Código Lean 4 y Scripts de Réplica, CI Verificado, `0 sorry`):** [github.com/vaguiarl/ecu_lean-law](https://github.com/vaguiarl/ecu_lean-law)
> - **Descargar el Working Paper Completo en Word (24 págs., inglés):** [Debugging Labor Laws: Model-Free Statutory Inefficiencies and Administrative Evidence from Ecuador](https://github.com/vaguiarl/ecu_lean-law/raw/main/paper/Debugging_Labor_Laws_Ecuador_2026_Working_Paper.docx)

---

Cada pocos años, el Ecuador —como casi toda América Latina— vuelve a enfrascarse en la misma discusión agotadora sobre reforma laboral. Un bando sostiene que las normas rígidas protegen al trabajador contra abusos. El otro sostiene que esas mismas normas destruyen el empleo formal. Ambos bandos hablan en paralelo porque sus argumentos dependen de modelos económicos discutibles y preferencias ideológicas.

¿Y si una parte enorme del daño **no tuviera nada que ver con ideología ni con teoría económica**, sino con **errores literales en el código de la ley**?

Ese es exactamente el experimento que acabamos de completar. Tomamos el texto oficial consolidado al **18 de mayo de 2026** de todo el **Código del Trabajo del Ecuador** —**los 663 artículos completos, del Artículo 1 al Artículo 637**—, junto con la Constitución de 2008, la Ley de Seguridad Social, normas tributarias, acuerdos ministeriales y sentencias recientes, y lo tradujimos artículo por artículo a **Lean 4**, un verificador formal de pruebas matemáticas usado en ingeniería de software de alta seguridad.

Nuestra regla de oro fue absoluta: **cero modelos económicos dentro del código legal**. Lean no sabe nada de productividad, utilidades ni PIB. Simplemente verifica qué implica lógicamente el texto de la ley cuando los 663 artículos operan todos al mismo tiempo.

Luego llevamos los errores detectados por el código directamente a los **registros oficiales del INEC (2006–2026)** —301,643 entrevistas de la ENEMDU 2026 y 15.4 millones de registros administrativos firma-año del REEM 2006–2025 (siguiendo a 93,206 empresas año tras año)— para medir si las empresas y los trabajadores realmente reaccionan y ponerle precio exacto en dólares.

Esto es lo que encontramos.

---

## Un Ejemplo Antes que Nada: El "Recargo" del +50% en Horas Extras que Cuesta *Menos* que Contratar

Supongamos que una empresa en Ecuador en 2026 necesita 160 horas adicionales de trabajo al mes al salario básico unificado (**$482/mes**). Tiene dos caminos 100% legales:

1. **Contratar a una nueva persona a tiempo completo:** Sumando salario base ($482), décimo tercer sueldo ($40.17), décimo cuarto sueldo ($40.17), aporte patronal al IESS (11.15% = $53.74), provisión de vacaciones ($20.08) y fondos de reserva desde el segundo año (8.33% = $40.16), el costo legal total es **$676.29 al mes** (**$8,115 al año**).
2. **Pagar horas suplementarias ("+50% de recargo") a personal existente:** El Art. 55 del Código del Trabajo calcula el valor de la hora dividiendo el sueldo mensual para **240 horas** (30 días calendario × 8 horas, ¡contando fines de semana como si fueran trabajados!). Al multiplicar por el recargo del +50%, **`1.5 ÷ 240` es exactamente igual a `1 ÷ 160`** —el valor de una hora normal en un mes laboral de 160 horas. Peor aún: las horas extras **no generan un segundo décimo cuarto sueldo** (Art. 113). Costo legal total de 160 horas extras con "+50% de recargo": **$636.13 al mes** —**$40.16/mes más barato** que contratar a alguien nuevo, y **$514 al año más barato** a lo largo de todo un año laboral.

```lean
-- Código real que compila en EcuadorLaborLaw/ModelFreeInefficiencies.lean:
def overtimeDaytimeBasePay (monthlyWage : Cents) (hours : Nat) : Cents :=
  (monthlyWage * 3 * hours) / 480   -- (w / 240) * 1.5 * horas = w * horas / 160

theorem art55_160h_overtime_equals_base_monthly_wage (w : Cents) :
    overtimeDaytimeBasePay w 160 = w := by ... -- verificado con 0 sorry
```

No hace falta ningún modelo económico —ni ninguna ideología— para ver que esa fórmula está rota. Una penalización diseñada para desincentivar el exceso de jornada y fomentar nuevas contrataciones hace matemáticamente exactamente lo contrario.

---

## ¿Por Qué Usar Lean 4 Si la Aritmética Es Tan Simple? **Detección a Escala**

Cualquier buen abogado pregunta de inmediato: *"Una vez que me muestras que `1.5 ÷ 240 = 1 ÷ 160`, lo verifico en una servilleta. ¿Para qué formalizar 663 artículos en Lean 4?"*

Porque una vez encontrado el error, explicarlo toma tres líneas. **Descubrir sistemáticamente todos los errores escondidos en la interacción de 663 artículos —sin seleccionar ejemplos a dedo— es donde la lectura humana artículo por artículo falla.**

Al traducir **los 663 artículos del Código del Trabajo vigente al 18 de mayo de 2026** dentro de un mismo repositorio verificable (`17,079` líneas de código Lean 4, `371` reglas ejecutables, **`290` teoremas verificados**, `0 sorry`, [verificado automáticamente en GitHub Actions](https://github.com/vaguiarl/ecu_lean-law)), escaneamos el código completo a escala y clasificamos **todos los problemas legales en cinco grandes categorías**:

- **1. Fórmulas que Invierten Incentivos y Precipicios de Beneficios (Foco Económico Principal):** La paradoja del divisor de 240 horas (−$514/año frente a contratar); la cuña regresiva del 40.3% creada por el décimo cuarto fijo de $482; el precipicio de 60 días del Seguro de Desempleo ($1,687); la rotación legal en período de prueba de 89 días (estrictamente más barata que retener a un trabajador); el impuesto retroactivo del 3,125% a los aumentos al final de la carrera por el Art. 95/188; y la tabla de mortalidad de 1938 en la jubilación patronal.
- **2. 26 Saltos por Número de Cabezas y No por Horas Trabajadas (Foco Económico Principal):** Contar *personas* en lugar de horas equivalentes a tiempo completo crea un **muro triple exactamente en 25 trabajadores**: el Art. 42(33) (cuota del 4% de discapacidad, multa de $4,820/mes), una **ley recién promulgada el 14 de mayo de 2025 (Art. 42.3)** sobre trabajadores mayores de 40 años, y el Art. 430 (enfermería obligatoria). Contratar a 25 personas a tiempo parcial de 8h/semana (equivalente a solo 5 empleos completos, $2,410 de nómina) genera una multa de **$4,820/mes —el 200% de toda la nómina—**, mientras 24 trabajadores a tiempo completo ($11,568 de nómina) pagan **$0**. Dividir una empresa de 25 en dos compañías de 24 y 1 baja legalmente la obligación a **$0**.
- **3. Normas Imposibles de Cumplir e Inversiones No Monótonas:** El escaneo completo de los 663 artículos destapó fallas que pasan totalmente inadvertidas en lecturas parciales:
  - **El Art. 42.3 (14 de mayo de 2025) se contradice entre dos párrafos seguidos:** El inciso 1 exige 1 trabajador mayor de 40 años en 25 trabajadores y el **1%** sobre 25 (1 trabajador en 100), mientras el inciso 2 exige que no sea menor al **4%** (4 trabajadores en 100).
  - **Los Arts. 165 y 168 son matemáticamente imposibles de cumplir a la vez:** Para empresas industriales de 5 a 9 trabajadores, el Art. 165 obliga a tener al menos 1 aprendiz, pero el tope del 10% del Art. 168 permite **0**.
  - **Arts. 233 vs. 248 (contratación colectiva):** Pactar una indemnización de 13 meses en lugar de 12 *reduce* el pago durante una revisión colectiva de **24 meses a 13 meses**.
  - **Art. 438 (tabla de incapacidades):** Una *mejor* agudeza visual (`0.6`) recibe *mayor* indemnización (`15%`) que una vista *peor* (`0.5` → `10%`), y la edad exacta de 40 años queda sin definición (igual que el Art. 139 olvida a mujeres de 19–20 años y el Art. 369 deja un vacío exacto en el día 730).
- **4. Multas Congeladas de $1 a $80 y una Trampa Oculta de 48× (`10` Artículos Nominales Obsoletos):** El fraude doloso en utilidades tiene una multa máxima legal de **$80** (Art. 107); negar la contabilidad al inspector cuesta **$1–$4** (Art. 128); el abuso de un inspector cuesta **$4** (Art. 547). En sentido opuesto, el texto literal del Art. 628 todavía imprime un tope de **$200**, aunque el Mandato Constituyente No. 8 lo subió **48 veces hasta $9,640** (20 SBU).
- **5. Decaimiento Estructural del Código y Conflictos Constitucionales:** El Acuerdo MDT-2026-059 colisiona directamente con los Arts. 47 y 55 CT bajo el Art. 425 CRE; el **Art. 148** vigente sigue sancionando al **Art. 146 derogado en 2006** y el **Art. 180** vigente sigue remitiendo al **Art. 181 derogado en 2015**; los Arts. 152.2 y 155.2 duplican exactamente la misma licencia de adopción de 30 días; y los **Arts. 486 y 539 siguen dividiendo al Ecuador en 22 provincias**, omitiendo a Santo Domingo de los Tsáchilas y Santa Elena casi veinte años después de su creación en 2007.

Puedes buscar y revisar cada uno de los 663 artículos directamente en nuestro **[Explorador Interactivo Online en Lean 4](https://vaguiarl.github.io/ecu_lean-law/)**.

---

## El Foco en el Costo Real: ¿De Verdad Reaccionan las Empresas y los Trabajadores?

No todos los errores pesan igual en la economía. Omitir dos provincias es un bochorno de técnica legislativa; **las fórmulas invertidas y los saltos por cabeza distorsionan el empleo, los salarios y el crecimiento de millones de ecuatorianos cada día**. Por eso, en el núcleo empírico del estudio nos enfocamos estrictamente en probar y costear las **principales ineficiencias económicas** con datos oficiales del INEC.

### 1. Horas Extras Masivas y Extinción del Trabajo Formal a Tiempo Parcial

En las 11 rondas de la ENEMDU 2026, el **23% de los asalariados privados formales (305,881 personas)** trabaja habitualmente más de 40 horas semanales —más de **seis veces** el nivel del sector público (3.7%). Incluso entre quienes reportan recibir **horas extras pagadas**, el salario por hora permanece completamente plano (−0.3%/hora, rechazando un recargo real del +50% por 6.6 errores estándar). Peor aún: el **91%** de quienes trabajan más de 40 horas en el sector formal lo registran simplemente como *"horario normal"* sin recargo.

![Uso Excesivo de Horas Extras y Salario por Hora Plano sobre 40h (ENEMDU 2026)](https://raw.githubusercontent.com/vaguiarl/ecu_lean-law/main/empirical/figures/fig1_overtime_240h_paradox.png)

La otra cara de la moneda es la **casi total extinción del trabajo formal a tiempo parcial**. Por culpa de las reglas por cabeza, apenas el **2.9%** de los trabajadores privados formales trabaja ≤30 horas/semana, frente al **27.9%** de los informales (**309,666 personas, 55% mujeres**). En empresas grandes (100+ empleados), las horas extras formales superan al tiempo parcial formal en **15 a 1**.

### 2. El Muro de los 25 Trabajadores: Empresas Faltantes, División Societaria y 20 Años de Seguimiento

En el universo completo de **15.4 millones de registros empresariales (REEM 2006–2025)**, las sociedades privadas con fines de lucro en 2025 se desploman **−22.9% en un solo escalón**, cayendo de **336 empresas con 24 trabajadores** a **259 empresas con 25 trabajadores** —mientras los umbrales sin auditoría automática (30 trabajadores) y los cortes falsos de placebo (18, 38 y 62) muestran **distorsión exactamente cero**.

![Empresas Faltantes en Cortes Auditados vs. Cero Efecto en Placebos (REEM 2012–2025)](https://raw.githubusercontent.com/vaguiarl/ecu_lean-law/main/empirical/figures/fig5_reem2025_bunching_n25.png)

Veinte años de historia confirman la causalidad: entre **2006 y 2009** (antes de que la cuota del 4% entrara plenamente en vigor en 2010), el hueco de empresas en 25–28 trabajadores era **cero exacto**. Desde **2010**, saltó de golpe y se mantuvo positivo durante **los 16 años consecutivos hasta 2025** (probabilidad por azar: 1 en 65,536). Justo al pasar de 24 a 25, la proporción de firmas constituidas como sociedades formales cae **−4.9 puntos porcentuales** —evidencia directa de fragmentación societaria.

![Estudio de Evento de 20 Años (2006–2025) y División Societaria en 25 Trabajadores](https://raw.githubusercontent.com/vaguiarl/ecu_lean-law/main/empirical/figures/fig6_reem_event_study_2006_2025.png)

Al seguir a las **mismas 93,206 empresas año tras año** (472,867 transiciones anuales), descubrimos el mecanismo exacto: al llegar a 24 trabajadores, la probabilidad de contratar cae **−2.8 puntos porcentuales** (−3.4 pp en sociedades), y el **88% de esa caída proviene exclusivamente de contrataciones pequeñas canceladas (+1 a +3 personas)**, mientras que las **expansiones grandes (+5 o más trabajadores)** que amortizan el costo fijo muestran **cero freno (+0.16 pp, p = 0.74)**. El mismo cuello de botella se repite en **49→50 trabajadores** (−3.1 pp), aparece en el cierre del año (**Q3→Q4**, −2.3 pp), congela incluso a **empresas en auge** cuyas ventas crecieron ≥22% y es **cero exacto** en los cuatro placebos (incluyendo entidades públicas en 25).

![Prueba Longitudinal 2006–2025: Empresas en 24 Cancelan Contrataciones Pequeñas pero Mantienen Saltos Grandes](https://raw.githubusercontent.com/vaguiarl/ecu_lean-law/main/empirical/figures/fig8_reem_longitudinal_dynamics.png)

### 3. La Pared del SBU ($482) y la Trampa de los 60 Días del IESS

En la ENEMDU 2026, los salarios brutos a tiempo completo se acumulan masivamente en exactos **$482** (`25` personas en $481 → **`4,578`** en $482 → `60` en $483), donde la afiliación al IESS salta **+51 puntos porcentuales**. Sin embargo, **273,426 trabajadores informales a tiempo completo (el 38% del total)** ya ganan entre **$482 y $676.29** —ya cumplen el salario mínimo legal, pero quedan fuera del IESS bloqueados por la cuña regresiva del +40.3%.

![Acumulación en el SBU de $482, Salto de Formalidad y Banda de Exclusión ($482–$676.29)](https://raw.githubusercontent.com/vaguiarl/ecu_lean-law/main/empirical/figures/fig2_sbu482_rd_bunching.png)

Y entre desempleados con empleo formal previo, quienes fueron **despedidos involuntariamente** (elegibles para los $1,687 del fondo solidario solo después del día 60) se disparan en las **semanas 8 a 12** (**28.2%** frente a **18.7%** entre renuncias voluntarias no elegibles —un retraso excedente controlado de **+8.3 puntos porcentuales**).

![Precipicio de 60 Días del Seguro de Desempleo del IESS (ENEMDU 2026)](https://raw.githubusercontent.com/vaguiarl/ecu_lean-law/main/empirical/figures/fig4_ui_60day_cliff.png)

---

## La Conclusión: Cuánto Ahorra el Ecuador Si Corregimos Estos Errores Mañana

El hallazgo jurídico más contundente de codificar la Constitución de 2008 dentro de Lean 4 es que **corregir los cinco errores cuantificados requiere CERO Reforma Constitucional** —bastan reformas técnicas mediante Ley Ordinaria (Código del Trabajo) y Ley Orgánica (LSS / Discapacidades), todas estrictamente pro-trabajador o neutrales en ingreso neto bajo el Art. 326 CRE.

Separando las cuentas para evitar **cualquier doble conteo** (frente al PIB nominal de $130,320 millones del Banco Central):

![Costo Económico, Fiscal y de Empleo de los Errores Legales Cuantificados (2025–2026)](https://raw.githubusercontent.com/vaguiarl/ecu_lean-law/main/empirical/figures/fig7_macro_cost_breakdown.png)

- **PIB / Bienestar Real Recuperado (Desperdicio Eliminado):** **$436M – $1,073M por año** (**0.33% – 0.82% del PIB**; piso micro estricto de **$321M – $573M/año**). En valor presente a 10 años (al 5% real), equivale a **$3,400M – $8,300M** —prácticamente un programa completo del FMI generado únicamente corrigiendo errores de redacción, con cero deuda externa.
- **Rescate Directo de Caja al IESS:** **$253M – $598M por año** (**0.19% – 0.46% del PIB**) en aportes del 20.6% hoy fugados —un alivio directo al déficit actuarial del IESS.
- **Empleo Formal Destrabado:** **92,000 – 181,000** nuevos empleos formales (incluyendo **61,000 – 124,000 empleos formales a tiempo parcial**, más de la mitad para mujeres), **más** hasta **273,400** trabajadores informales a tiempo completo que ya ganan ≥$482 incorporables al IESS.
- **Recuperación al Bolsillo del Trabajador *(Transferencia, NO sumada al PIB)*:** Corregir el divisor de 240 horas (`240 → 173.33`) y hacer cumplir el pago de horas extras devuelve **$231M – $810M al año** directamente al salario de los trabajadores formales.
- **Y Es Apenas una Cota Inferior:** Estas cifras valoran solo **5 de las 11** ineficiencias principales —dejando fuera la jubilación patronal (Art. 216), la compresión salarial por despido al final de la carrera (Art. 95/188) y la rotación en período de prueba (Art. 15).

---

## Ciencia Abierta: Audita Cada Artículo Tú Mismo

Publicamos `ecu_lean-law` bajo licencia MIT abierta para que cualquier abogado, economista, juez o legislador pueda auditar cada artículo, cada prueba en Lean 4 y cada cálculo empírico (incluyendo la guía paso a paso de formalización en el Apéndice A del paper):

- **Explorador Interactivo Online en Lean 4 (Los 663 Artículos, Español / Inglés):** https://vaguiarl.github.io/ecu_lean-law/
- **Repositorio en GitHub (Código Lean 4, Verificación CI y Scripts INEC):** https://github.com/vaguiarl/ecu_lean-law
- **Descargar el Working Paper Completo en Word (24 págs.):** https://github.com/vaguiarl/ecu_lean-law/raw/main/paper/Debugging_Labor_Laws_Ecuador_2026_Working_Paper.docx

Los abogados auditan si la traducción de cada artículo coincide con la realidad jurídica; Lean 4 garantiza cero errores lógicos escondidos entre los 663 artículos; y los datos administrativos le dicen al país cuánto cuesta cada falla. Así es como sacamos la reforma laboral de la trinchera ideológica y empezamos a **depurar la ley**.
