import EcuadorLaborLaw.Corpus.Schema

/-!
# Código del Trabajo — Título I, Caps. IX–XI: Terminación, Desahucio, Despido, Fondos de Reserva y Jubilación Patronal (Arts. 169–219)

Line-by-line formalization of all 54 enacted and repealed articles in Chapters IX, X, and XI of
Title I of Ecuador's *Código del Trabajo* (Codificación No. 2005-017, updated through Suplemento
del Registro Oficial No. 286, 18-V-2026):
- Capítulo IX: De la terminación del contrato de trabajo (Arts. 169–183)
- Capítulo X: Del desahucio y del despido (Arts. 184–195.3)
- Capítulo XI: Del fondo de reserva, de su disponibilidad y de la jubilación (Arts. 196–219)

Pure law: zero exogenous economic models.
-/

namespace EcuadorLaborLaw.Corpus.TituloI_Cap9_11

/-- Art. 169.- Causas para la terminación del contrato individual. -/
def art169 : ArticleRecord := {
  id := "169"
  artNum := 169
  titulo := "Título I"
  heading := "Causas para la terminación del contrato individual"
  status := .reformado "Ley s/n Art. 26 (R.O. 483-3S, 20-IV-2015) num. 9; LOAH Disp. Interp. Única (R.O. 229-S, 22-VI-2020); CC Sent. 94-20-IN/25 (R.O. E.C. 9, 28-III-2025)"
  category := .terminacionIndemnizacion
  summary := "Enumera nueve causales de terminación del contrato individual: acuerdo, conclusión de obra, fuerza mayor (cese total bajo LOAH/CC 94-20-IN/25), visto bueno (Arts. 172-173) y desahucio del trabajador."
  monetaryUnit := .none
  threshold := none
  citesCT := ["172", "173"]
}

/-- Art. 170.- Terminación sin desahucio. -/
def art170 : ArticleRecord := {
  id := "170"
  artNum := 170
  titulo := "Título I"
  heading := "Terminación sin desahucio"
  status := .vigente
  category := .terminacionIndemnizacion
  summary := "En conclusión de obra, período de labor o servicios (Art. 169 num. 3), la relación termina sin desahucio si consta estipulado por escrito y se otorga finiquito ante autoridad del trabajo."
  monetaryUnit := .none
  threshold := none
  citesCT := ["169"]
}

/-- Art. 171.- Obligación del cesionario y derecho del trabajador. -/
def art171 : ArticleRecord := {
  id := "171"
  artNum := 171
  titulo := "Título I"
  heading := "Obligación del cesionario y derecho del trabajador"
  status := .vigente
  category := .terminacionIndemnizacion
  summary := "En cesión o enajenación de empresa o negocio, el sucesor debe cumplir los contratos del antecesor; si el trabajador opta por continuar la relación laboral, no hay lugar a indemnizaciones."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 172.- Causas por las que el empleador puede dar por terminado el contrato. -/
def art172 : ArticleRecord := {
  id := "172"
  artNum := 172
  titulo := "Título I"
  heading := "Causas por las que el empleador puede dar por terminado el contrato"
  status := .reformado "Ley s/n Art. 8 (R.O. 116-S, 9-XI-2017) nums. 6-8; Ley s/n Art. 5 (R.O. 559-S, 16-V-2024) num. 8 violencia y acoso laboral"
  category := .terminacionIndemnizacion
  summary := "Ocho causales de visto bueno patronal: faltas o abandono mayor a 3 días en un mes, indisciplina, falta de probidad, injurias, ineptitud, denuncia IESS infundada (2 años estabilidad si es justa), seguridad y acoso."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "Abandono injustificado mayor a 3 días consecutivos en un período mensual (num. 1); denuncia IESS justificada garantiza 2 años de estabilidad (num. 6)"
  }
  citesCT := []
}

/-- Art. 173.- Causas para que el trabajador pueda dar por terminado el contrato. -/
def art173 : ArticleRecord := {
  id := "173"
  artNum := 173
  titulo := "Título I"
  heading := "Causas para que el trabajador puede dar por terminado el contrato"
  status := .reformado "Ley s/n Art. 27 (R.O. 483-3S, 20-IV-2015) num. 1; Ley s/n Art. 9 (R.O. 116-S, 9-XI-2017) nums. 2-4; Ley s/n Art. 6 (R.O. 559-S, 16-V-2024) num. 4"
  category := .terminacionIndemnizacion
  summary := "Cuatro causales de visto bueno del trabajador: injurias graves o discriminatorias (Art. 195.3), impuntualidad o falta de pago, labor distinta (salvo Art. 52) y violencia o acoso laboral con carga probatoria patronal."
  monetaryUnit := .none
  threshold := none
  citesCT := ["52", "195.3"]
}

/-- Art. 174.- Casos en los que el empleador no puede dar por terminado el contrato. -/
def art174 : ArticleRecord := {
  id := "174"
  artNum := 174
  titulo := "Título I"
  heading := "Casos en los que el empleador no puede dar por terminado el contrato"
  status := .vigente
  category := .terminacionIndemnizacion
  summary := "Prohíbe terminar el contrato por enfermedad no profesional mientras no exceda de 1 año (salvo Art. 14, embriaguez o reyerta), servicio militar o cargo público (1 mes retorno) y descanso por parto (Art. 153)."
  monetaryUnit := .none
  threshold := some {
    metric := "years"
    cutoff := 1
    isHeadcountNotFTE := false
    description := "Protección contra terminación por incapacidad temporal no profesional mientras no exceda de 1 año (num. 1); 1 mes tras servicio militar o cargo público (num. 2)"
  }
  citesCT := ["14", "153"]
}

/-- Art. 175.- Caso de enfermedad no profesional del trabajador. -/
def art175 : ArticleRecord := {
  id := "175"
  artNum := 175
  titulo := "Título I"
  heading := "Caso de enfermedad no profesional del trabajador"
  status := .reformado "Ley s/n Art. 28 (R.O. 483-3S, 20-IV-2015)"
  category := .terminacionIndemnizacion
  summary := "El empleador no podrá despedir intempestivamente al trabajador durante el tiempo que padezca enfermedad no profesional que lo inhabilite para el trabajo, mientras aquella no exceda de un año."
  monetaryUnit := .none
  threshold := some {
    metric := "years"
    cutoff := 1
    isHeadcountNotFTE := false
    description := "Prohibición de despido intempestivo durante enfermedad no profesional inhabilitante hasta por 1 año"
  }
  citesCT := []
}

/-- Art. 176.- Obligación del trabajador que hubiere recuperado su salud. -/
def art176 : ArticleRecord := {
  id := "176"
  artNum := 176
  titulo := "Título I"
  heading := "Obligación del trabajador que hubiere recuperado su salud"
  status := .vigente
  category := .prescripcionPlazo
  summary := "El trabajador recuperado debe volver dentro de los 30 días siguientes o caduca su derecho a reintegro e indemnización del Art. 179; tampoco procede si laboró no ocasionalmente para otro empleador."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 30
    isHeadcountNotFTE := false
    description := "Plazo de 30 días siguientes a la recuperación de salud para reintegrarse bajo pena de caducidad"
  }
  citesCT := ["179"]
}

/-- Art. 177.- Obligación del trabajador de comunicar su enfermedad. -/
def art177 : ArticleRecord := {
  id := "177"
  artNum := 177
  titulo := "Título I"
  heading := "Obligación del trabajador de comunicar su enfermedad"
  status := .vigente
  category := .obligacionTrabajador
  summary := "El trabajador que padezca enfermedad no profesional debe comunicarlo por escrito al empleador y a la inspección del trabajo dentro de los 3 primeros días; caso contrario se presume inexistente."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "Aviso escrito obligatorio al empleador e inspección dentro de los 3 primeros días de enfermedad"
  }
  citesCT := []
}

/-- Art. 178.- Comprobación de la enfermedad no profesional del trabajador. -/
def art178 : ArticleRecord := {
  id := "178"
  artNum := 178
  titulo := "Título I"
  heading := "Comprobación de la enfermedad no profesional del trabajador"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Comprobación con certificado médico (preferiblemente del IESS); el empleador puede verificar con su médico y, ante discrepancia, el inspector nombra un tercer facultativo a costa del empleador."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 179.- Indemnización por no recibir al trabajador. -/
def art179 : ArticleRecord := {
  id := "179"
  artNum := 179
  titulo := "Título I"
  heading := "Indemnización por no recibir al trabajador"
  status := .vigente
  category := .terminacionIndemnizacion
  summary := "Si el empleador se niega a recibir al trabajador recuperado en iguales condiciones, debe pagarle 6 meses de remuneración, demás derechos y los honorarios y gastos judiciales del juicio."
  monetaryUnit := .wageMultiple 60000
  threshold := none
  citesCT := []
}

/-- Art. 180.- Causales de terminación de los contratos previstos en el artículo 14. -/
def art180 : ArticleRecord := {
  id := "180"
  artNum := 180
  titulo := "Título I"
  heading := "Causales de terminación de los contratos previstos en el artículo 14"
  status := .vigente
  category := .terminacionIndemnizacion
  summary := "Los contratos del Art. 14 terminan por causas de los Arts. 172 y 173; en terminación intempestiva remite al artículo siguiente (Art. 181), derogado en 2015."
  monetaryUnit := .none
  threshold := none
  citesCT := ["14", "172", "173", "181"]
}

/-- Art. 181.- (Derogado por el Art. 29 de la Ley s/n, R.O. 483-3S, 20-IV-2015). -/
def art181 : ArticleRecord := {
  id := "181"
  artNum := 181
  titulo := "Título I"
  heading := "Derogado"
  status := .derogado "Ley s/n Art. 29 (R.O. 483-3S, 20-IV-2015)"
  category := .derogado
  summary := "Artículo derogado por el Art. 29 de la Ley s/n (R.O. 483-3S, 20-IV-2015)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 182.- Pago para el regreso del trabajador. -/
def art182 : ArticleRecord := {
  id := "182"
  artNum := 182
  titulo := "Título I"
  heading := "Pago para el regreso del trabajador"
  status := .vigente
  category := .terminacionIndemnizacion
  summary := "Terminado el contrato por cualquier causa, el trabajador trasladado desde su residencia habitual tiene derecho al dinero necesario para su regreso, salvo el caso del Art. 172 num. 4."
  monetaryUnit := .none
  threshold := none
  citesCT := ["172"]
}

/-- Art. 183.- Calificación del visto bueno. -/
def art183 : ArticleRecord := {
  id := "183"
  artNum := 183
  titulo := "Título I"
  heading := "Calificación del visto bueno"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Las causas de los Arts. 172 y 173 deben calificarse por el inspector del trabajo; su resolución no impide acudir al Juez del Trabajo y solo tiene valor de informe apreciado con criterio judicial."
  monetaryUnit := .none
  threshold := none
  citesCT := ["172", "173"]
}

/-- Art. 184.- Desahucio. -/
def art184 : ArticleRecord := {
  id := "184"
  artNum := 184
  titulo := "Título I"
  heading := "Desahucio"
  status := .reformado "Ley s/n Art. 30 (R.O. 483-3S, 20-IV-2015); CNJ Res. 03-2025 (R.O. 745-6S, 17-II-2025)"
  category := .terminacionIndemnizacion
  summary := "Aviso escrito (incluso electrónico) del trabajador con al menos 15 días de anticipación al cese; aplica también a terminación por acuerdo (Art. 169 num. 2), salvo retiro voluntario (CNJ Res. 03-2025)."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 15
    isHeadcountNotFTE := false
    description := "Preaviso de al menos 15 días previo al cese definitivo (reducible por aceptación expresa del empleador)"
  }
  citesCT := ["169"]
}

/-- Art. 185.- Bonificaciones por desahucio. -/
def art185 : ArticleRecord := {
  id := "185"
  artNum := 185
  titulo := "Título I"
  heading := "Bonificaciones por desahucio"
  status := .reformado "Ley s/n Art. 31 (R.O. 483-3S, 20-IV-2015)"
  category := .terminacionIndemnizacion
  summary := "Por desahucio o acuerdo entre las partes, el empleador bonificará al trabajador con el 25% de la última remuneración mensual por cada año de servicio; liquidación dentro de 15 días tras el aviso."
  monetaryUnit := .wageMultiple 2500
  threshold := some {
    metric := "days"
    cutoff := 15
    isHeadcountNotFTE := false
    description := "Plazo de 15 días posteriores al aviso de desahucio para liquidar bonificaciones y derechos"
  }
  citesCT := []
}

/-- Art. 186.- (Derogado por el Art. 32 de la Ley s/n, R.O. 483-3S, 20-IV-2015). -/
def art186 : ArticleRecord := {
  id := "186"
  artNum := 186
  titulo := "Título I"
  heading := "Derogado"
  status := .derogado "Ley s/n Art. 32 (R.O. 483-3S, 20-IV-2015)"
  category := .derogado
  summary := "Artículo derogado por el Art. 32 de la Ley s/n (R.O. 483-3S, 20-IV-2015)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 187.- Garantías para dirigentes sindicales. -/
def art187 : ArticleRecord := {
  id := "187"
  artNum := 187
  titulo := "Título I"
  heading := "Garantías para dirigentes sindicales"
  status := .reformado "Ley s/n Art. 33 (R.O. 483-3S, 20-IV-2015)"
  category := .terminacionIndemnizacion
  summary := "Declara ineficaz el despido intempestivo del miembro de directiva sindical; la garantía dura el período de funciones y 1 año más, salvo terminación por causas del Art. 172."
  monetaryUnit := .none
  threshold := some {
    metric := "years"
    cutoff := 1
    isHeadcountNotFTE := false
    description := "Garantía de estabilidad sindical durante el ejercicio de funciones y 1 año adicional"
  }
  citesCT := ["172"]
}

/-- Art. 188.- Indemnización por despido intempestivo. -/
def art188 : ArticleRecord := {
  id := "188"
  artNum := 188
  titulo := "Título I"
  heading := "Indemnización por despido intempestivo"
  status := .reformado "CNJ Res. 02-2025 (R.O. 745-6S, 17-II-2025): última mejor remuneración"
  category := .terminacionIndemnizacion
  summary := "Escala despido intempestivo: 3 meses hasta 3 años; 1 mes/año (tope 25 meses) si pasa 3 años; fracción = año completo; 20 a <25 años suma jubilación proporcional; depósito en 48h si ratifica; Art. 185 aparte."
  monetaryUnit := .wageMultiple 30000
  threshold := some {
    metric := "years"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "Hasta 3 años: 3 meses; >3 años: 1 mes/año hasta tope 25 meses (fracción = año completo); 20 a <25 años añade jubilación patronal proporcional"
  }
  citesCT := ["185"]
}

/-- Art. 189.- (Derogado por el Art. 34 de la Ley s/n, R.O. 483-3S, 20-IV-2015). -/
def art189 : ArticleRecord := {
  id := "189"
  artNum := 189
  titulo := "Título I"
  heading := "Derogado"
  status := .derogado "Ley s/n Art. 34 (R.O. 483-3S, 20-IV-2015)"
  category := .derogado
  summary := "Artículo derogado por el Art. 34 de la Ley s/n (R.O. 483-3S, 20-IV-2015)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 190.- Indemnización al empleador por falta de desahucio. -/
def art190 : ArticleRecord := {
  id := "190"
  artNum := 190
  titulo := "Título I"
  heading := "Indemnización al empleador por falta de desahucio"
  status := .vigente
  category := .terminacionIndemnizacion
  summary := "El trabajador que sin causa justa y sin dejar reemplazo aceptado abandone intempestivamente el trabajo sin desahucio, pagará al empleador una suma equivalente a 15 días de remuneración."
  monetaryUnit := .wageMultiple 5000
  threshold := some {
    metric := "days"
    cutoff := 15
    isHeadcountNotFTE := false
    description := "Indemnización al empleador equivalente a 15 días de remuneración por abandono sin desahucio"
  }
  citesCT := []
}

/-- Art. 191.- Indemnizaciones y bonificaciones al trabajador. -/
def art191 : ArticleRecord := {
  id := "191"
  artNum := 191
  titulo := "Título I"
  heading := "Indemnizaciones y bonificaciones al trabajador"
  status := .vigente
  category := .terminacionIndemnizacion
  summary := "Tiene derecho a las indemnizaciones de los Arts. 187 y 188 y a las bonificaciones del capítulo el trabajador que se separe por una de las causas determinadas en el Art. 173."
  monetaryUnit := .none
  threshold := none
  citesCT := ["173", "187", "188"]
}

/-- Art. 192.- Efectos del cambio de ocupación. -/
def art192 : ArticleRecord := {
  id := "192"
  artNum := 192
  titulo := "Título I"
  heading := "Efectos del cambio de ocupación"
  status := .vigente
  category := .terminacionIndemnizacion
  summary := "Cambio de ocupación por orden patronal sin consentimiento se tiene como despido intempestivo aun sin mengua salarial o de categoría, si se reclama dentro de 60 días (excepción: cuerpos de bomberos)."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 60
    isHeadcountNotFTE := false
    description := "Plazo de 60 días siguientes a la orden para reclamar cambio inconsentido de ocupación como despido"
  }
  citesCT := []
}

/-- Art. 193.- Caso de liquidación del negocio. -/
def art193 : ArticleRecord := {
  id := "193"
  artNum := 193
  titulo := "Título I"
  heading := "Caso de liquidación del negocio"
  status := .vigente
  category := .terminacionIndemnizacion
  summary := "En liquidación definitiva se dará aviso con 1 mes de anticipación (efectos de desahucio) y se pagará Arts. 185 y 188; si reabre el mismo negocio dentro de 1 año debe readmitir a los trabajadores."
  monetaryUnit := .none
  threshold := some {
    metric := "years"
    cutoff := 1
    isHeadcountNotFTE := false
    description := "Aviso previo de 1 mes para liquidar negocio; deber de readmisión si reabre dentro de 1 año"
  }
  citesCT := ["185", "188"]
}

/-- Art. 194.- Caso de incumplimiento del empleador en el contrato por obra o a destajo. -/
def art194 : ArticleRecord := {
  id := "194"
  artNum := 194
  titulo := "Título I"
  heading := "Caso de incumplimiento del empleador en el contrato por obra o a destajo"
  status := .vigente
  category := .terminacionIndemnizacion
  summary := "En trabajo por obra o a destajo, si el empleador incumple o interrumpe, pagará al trabajador la parte ejecutada más un porcentaje fijado discrecionalmente por la autoridad (salvo régimen artesanal)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 195.- Caso de incumplimiento del contrato por el trabajador. -/
def art195 : ArticleRecord := {
  id := "195"
  artNum := 195
  titulo := "Título I"
  heading := "Caso de incumplimiento del contrato por el trabajador"
  status := .vigente
  category := .terminacionIndemnizacion
  summary := "Cuando el trabajador rehúye ejecutar o concluir la obra, la autoridad puede compelerlo o indemnizar al empleador mediante rebaja del 1% del precio pactado por cada día de retardo hasta la entrega."
  monetaryUnit := .percentPool 100
  threshold := some {
    metric := "days"
    cutoff := 1
    isHeadcountNotFTE := false
    description := "Rebaja del 1% sobre el precio pactado por cada día de retardo imputable al trabajador"
  }
  citesCT := []
}

/-- Art. 195.1.- Prohibición de despido y declaratoria de ineficaz. -/
def art195_1 : ArticleRecord := {
  id := "195.1"
  artNum := 195
  titulo := "Título I"
  heading := "Prohibición de despido y declaratoria de ineficaz"
  status := .reformado "Ley s/n Art. 35 (R.O. 483-3S, 20-IV-2015) — artículo agregado"
  category := .terminacionIndemnizacion
  summary := "Declara ineficaz el despido intempestivo de personas trabajadoras en estado de embarazo o asociado a gestación o maternidad por inamovilidad, y de dirigentes sindicales por el plazo del Art. 187."
  monetaryUnit := .none
  threshold := none
  citesCT := ["187"]
}

/-- Art. 195.2.- Acción de despido ineficaz. -/
def art195_2 : ArticleRecord := {
  id := "195.2"
  artNum := 195
  titulo := "Título I"
  heading := "Acción de despido ineficaz"
  status := .reformado "Ley s/n Art. 35 (R.O. 483-3S, 20-IV-2015); sustituido por Ley s/n Disp. Ref. 1ra (R.O. 517-S, 26-VI-2019)"
  category := .procedimientoAutoridad
  summary := "La acción de despido ineficaz debe deducirse ante el Juez del Trabajo en el plazo máximo de 30 días; permite medidas cautelares de reintegro inmediato y audiencia sumaria bajo plazos del COGEP."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 30
    isHeadcountNotFTE := false
    description := "Plazo máximo de 30 días desde el despido para ejercer la acción judicial de despido ineficaz"
  }
  citesCT := []
}

/-- Art. 195.3.- Efectos. -/
def art195_3 : ArticleRecord := {
  id := "195.3"
  artNum := 195
  titulo := "Título I"
  heading := "Efectos"
  status := .reformado "Ley s/n Art. 35 (R.O. 483-3S, 20-IV-2015) — artículo agregado"
  category := .terminacionIndemnizacion
  summary := "Declarada la ineficacia se pagan remuneraciones pendientes más 10% de recargo; si trabajador no sigue o hay discriminación recibe 1 año adicional de remuneración; discapacidad remite a Ley Orgánica de Discapacidades."
  monetaryUnit := .wageMultiple 120000
  threshold := none
  citesCT := []
}

/-- Art. 196.- Derecho al fondo de reserva. -/
def art196 : ArticleRecord := {
  id := "196"
  artNum := 196
  titulo := "Título I"
  heading := "Derecho al fondo de reserva"
  status := .vigente
  category := .jubilacionFondos
  summary := "Todo trabajador que preste servicios por más de 1 año tiene derecho a un mes de sueldo por cada año completo posterior al primero como fondo de reserva irrenunciable (cálculo según Art. 95)."
  monetaryUnit := .wageMultiple 10000
  threshold := some {
    metric := "years"
    cutoff := 1
    isHeadcountNotFTE := false
    description := "Requiere más de 1 año de servicios; devenga 1 mes de sueldo por cada año completo posterior al primero"
  }
  citesCT := ["95"]
}

/-- Art. 197.- Caso de separación y de retorno del trabajador. -/
def art197 : ArticleRecord := {
  id := "197"
  artNum := 197
  titulo := "Título I"
  heading := "Caso de separación y de retorno del trabajador"
  status := .vigente
  category := .jubilacionFondos
  summary := "Si el trabajador se separa o es separado antes de completar el primer año no tiene derecho a fondo de reserva; si regresa al mismo empleador se suma el tiempo anterior al posterior."
  monetaryUnit := .none
  threshold := some {
    metric := "years"
    cutoff := 1
    isHeadcountNotFTE := false
    description := "Separación antes de completar 1 año excluye el fondo de reserva salvo retorno con suma de tiempos"
  }
  citesCT := []
}

/-- Art. 198.- Responsabilidad solidaria en el pago del fondo de reserva. -/
def art198 : ArticleRecord := {
  id := "198"
  artNum := 198
  titulo := "Título I"
  heading := "Responsabilidad solidaria en el pago del fondo de reserva"
  status := .vigente
  category := .jubilacionFondos
  summary := "Si el negocio o industria cambia de dueño o tenedor, el sucesor es solidariamente responsable por el fondo de reserva adeudado y el cambio no interrumpe el cómputo de años de servicio."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 199.- Efectos del pago indebido de fondo de reserva. -/
def art199 : ArticleRecord := {
  id := "199"
  artNum := 199
  titulo := "Título I"
  heading := "Efectos del pago indebido de fondo de reserva"
  status := .vigente
  category := .jubilacionFondos
  summary := "El trabajador no puede disponer del fondo de reserva sino en casos legales; toda transacción, pago o entrega contraria es nula y no da derecho al empleador a reclamar devolución."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 200.- Garantías para el fondo de reserva. -/
def art200 : ArticleRecord := {
  id := "200"
  artNum := 200
  titulo := "Título I"
  heading := "Garantías para el fondo de reserva"
  status := .vigente
  category := .jubilacionFondos
  summary := "El fondo de reserva es inembargable, incedible, irrenunciable e incompensable, salvo retención por abandono o delito declarado en sentencia y compensación con préstamos hipotecarios del parágrafo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 201.- Depósito del fondo de reserva. -/
def art201 : ArticleRecord := {
  id := "201"
  artNum := 201
  titulo := "Título I"
  heading := "Depósito del fondo de reserva"
  status := .reformado "Ley s/n Art. 4 num. 2 (R.O. 644-S, 29-VII-2009)"
  category := .jubilacionFondos
  summary := "El fondo de reserva se deposita mensualmente en el IESS si el trabajador está afiliado y ha decidido no recibirlo de manera mensual y directa por parte del empleador."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 202.- Pago directo al trabajador del fondo de reserva. -/
def art202 : ArticleRecord := {
  id := "202"
  artNum := 202
  titulo := "Título I"
  heading := "Pago directo al trabajador del fondo de reserva"
  status := .vigente
  category := .jubilacionFondos
  summary := "Al no afiliado al IESS (salvo Art. 200 y agrícolas) se le entrega al separarse el fondo de reserva más 6% de interés anual; si requiere cobro judicial favorable aplica recargo del 50%."
  monetaryUnit := .percentPool 5000
  threshold := none
  citesCT := ["200"]
}

/-- Art. 203.- Derecho de los deudos del trabajador al fondo de reserva. -/
def art203 : ArticleRecord := {
  id := "203"
  artNum := 203
  titulo := "Título I"
  heading := "Derecho de los deudos del trabajador al fondo de reserva"
  status := .vigente
  category := .jubilacionFondos
  summary := "Por fallecimiento del trabajador tendrán derecho al fondo de reserva sus deudos, observándose las disposiciones comunes sobre indemnizaciones del Título de Riesgos del Trabajo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 204.- Base para la liquidación del fondo de reserva. -/
def art204 : ArticleRecord := {
  id := "204"
  artNum := 204
  titulo := "Título I"
  heading := "Base para la liquidación del fondo de reserva"
  status := .vigente
  category := .jubilacionFondos
  summary := "Cuando no pueda fijarse por prueba plena el monto adeudado al trabajador por fondo de reserva, se tomará como base para la liquidación el promedio de los tres últimos años de servicio."
  monetaryUnit := .none
  threshold := some {
    metric := "years"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "Promedio de los últimos 3 años de servicio como base supletoria ante falta de prueba plena"
  }
  citesCT := []
}

/-- Art. 205.- Facultad para destinar el fondo de reserva a préstamos hipotecarios. -/
def art205 : ArticleRecord := {
  id := "205"
  artNum := 205
  titulo := "Título I"
  heading := "Facultad para destinar el fondo de reserva a préstamos hipotecarios"
  status := .vigente
  category := .jubilacionFondos
  summary := "Empleadores no obligados a depositar en el IESS pueden conceder préstamos hipotecarios a trabajadores con derecho a fondo de reserva, a pedido de la mayoría de trabajadores de la empresa."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 206.- Fines para los que se concederán los préstamos hipotecarios. -/
def art206 : ArticleRecord := {
  id := "206"
  artNum := 206
  titulo := "Título I"
  heading := "Fines para los que se concederán los préstamos hipotecarios"
  status := .vigente
  category := .jubilacionFondos
  summary := "Préstamos hipotecarios sobre fondos de reserva solo proceden para adquirir/construir vivienda propia, adquirir finca agrícola sin tenerla, o reparar/ampliar vivienda propia o de familiares directos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 207.- Tipo de interés y fines de inversión. -/
def art207 : ArticleRecord := {
  id := "207"
  artNum := 207
  titulo := "Título I"
  heading := "Tipo de interés y fines de inversión"
  status := .vigente
  category := .jubilacionFondos
  summary := "Los intereses estipulados en préstamos hipotecarios sobre fondo de reserva no podrán ser mayores del 6% anual y se invertirán en beneficio exclusivo de los trabajadores de la empresa."
  monetaryUnit := .percentPool 600
  threshold := none
  citesCT := []
}

/-- Art. 208.- Obligación de contratar seguro de desgravamen. -/
def art208 : ArticleRecord := {
  id := "208"
  artNum := 208
  titulo := "Título I"
  heading := "Obligación de contratar seguro de desgravamen"
  status := .vigente
  category := .jubilacionFondos
  summary := "El trabajador con préstamo hipotecario debe contratar seguro de desgravamen en el IESS; la falta de pago de 3 dividendos da lugar a declarar caducado el seguro y terminado el contrato."
  monetaryUnit := .none
  threshold := some {
    metric := "dividends"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "Falta de pago de 3 dividendos habilita declarar caducado el seguro de desgravamen y terminado el contrato"
  }
  citesCT := []
}

/-- Art. 209.- Préstamo de amortización gradual. -/
def art209 : ArticleRecord := {
  id := "209"
  artNum := 209
  titulo := "Título I"
  heading := "Préstamo de amortización gradual"
  status := .vigente
  category := .jubilacionFondos
  summary := "Si por examen médico el Departamento del Seguro de Desgravamen Hipotecario no acepta asumir el riesgo del deudor, la empresa o institución podrá otorgarle un préstamo de amortización gradual."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 210.- Cancelaciones. -/
def art210 : ArticleRecord := {
  id := "210"
  artNum := 210
  titulo := "Título I"
  heading := "Cancelaciones"
  status := .vigente
  category := .jubilacionFondos
  summary := "A la muerte del deudor hipotecario o al vencimiento del plazo, el Departamento del Seguro de Desgravamen entregará al empleador el monto asegurado y este cancelará el gravamen."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 211.- Efectos de la inversión temporal del fondo de reserva. -/
def art211 : ArticleRecord := {
  id := "211"
  artNum := 211
  titulo := "Título I"
  heading := "Efectos de la inversión temporal del fondo de reserva"
  status := .vigente
  category := .jubilacionFondos
  summary := "La inversión temporal en préstamos hipotecarios no modifica las garantías del Art. 200; el empleador mantendrá las reservas necesarias para pagar el fondo de reserva a quienes cesen."
  monetaryUnit := .none
  threshold := none
  citesCT := ["200"]
}

/-- Art. 212.- Tratamiento del fondo de reserva del trabajador que se separa del servicio. -/
def art212 : ArticleRecord := {
  id := "212"
  artNum := 212
  titulo := "Título I"
  heading := "Tratamiento del fondo de reserva del trabajador que se separa del servicio"
  status := .vigente
  category := .jubilacionFondos
  summary := "Si el trabajador se separa debiendo un préstamo hipotecario sobre fondo de reserva, el 10% del fondo se destina a reducir su deuda o dividendos y el 90% se entrega al trabajador."
  monetaryUnit := .percentPool 1000
  threshold := none
  citesCT := []
}

/-- Art. 213.- Caso de porcentaje mayor del diez por ciento. -/
def art213 : ArticleRecord := {
  id := "213"
  artNum := 213
  titulo := "Título I"
  heading := "Caso de porcentaje mayor del diez por ciento"
  status := .vigente
  category := .jubilacionFondos
  summary := "El 10% del Art. 212 para compensar préstamo hipotecario al separarse no impide que el trabajador estipule contractualmente un porcentaje mayor si lo estima conveniente."
  monetaryUnit := .percentPool 1000
  threshold := none
  citesCT := ["212"]
}

/-- Art. 214.- Reglamentación para operaciones de descuento de títulos hipotecarios. -/
def art214 : ArticleRecord := {
  id := "214"
  artNum := 214
  titulo := "Título I"
  heading := "Reglamentación para operaciones de descuento de títulos hipotecarios con los afiliados del Seguro General Obligatorio que carecen de vivienda propia sobre fondos de reserva"
  status := .vigente
  category := .jubilacionFondos
  summary := "El Presidente de la República reglamentará, previo dictamen del Consejo Directivo del IESS, las operaciones de descuento de títulos hipotecarios sobre fondos de reserva para afiliados sin vivienda."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 215.- Caso de trabajadores no incorporados al Seguro Social. -/
def art215 : ArticleRecord := {
  id := "215"
  artNum := 215
  titulo := "Título I"
  heading := "Caso de trabajadores no incorporados al Seguro Social"
  status := .vigente
  category := .jubilacionFondos
  summary := "Para trabajadores aún no incorporados al IESS con obligación patronal de depositar fondo de reserva en ese Instituto, la disponibilidad se sujeta a las reglas aplicables a afiliados."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 216.- Jubilación a cargo de empleadores. -/
def art216 : ArticleRecord := {
  id := "216"
  artNum := 216
  titulo := "Título I"
  heading := "Jubilación a cargo de empleadores"
  status := .reformado "Fe erratas R.O. 340 (23-VIII-2006); CNJ Res. 07-2021 (R.O. 502-S, 26-VII-2021); CNJ Res. 19-2024 (R.O. 690-S, 25-XI-2024); CNJ Res. 16-2025 (R.O. 159-6S, 7-XI-2025)"
  category := .jubilacionFondos
  summary := "Jubilación patronal tras 25+ años: 5% promedio anual últimos 5 años x años menos aportes/fondos, dividido para coef. IESS 1938; piso nominal $30 (única) o $20 (doble), tope = promedio último año (CNJ 07-2021)."
  monetaryUnit := .usdFixed 3000
  threshold := some {
    metric := "years"
    cutoff := 25
    isHeadcountNotFTE := false
    description := "25 o más años de servicio (continuo o interrumpido) para jubilación patronal; pisos nominales congelados de $30 (única) y $20 (doble)"
  }
  citesCT := []
}

/-- Art. 217.- Caso de fallecimiento de un trabajador en goce de pensión jubilar. -/
def art217 : ArticleRecord := {
  id := "217"
  artNum := 217
  titulo := "Título I"
  heading := "Caso de fallecimiento de un trabajador en goce de pensión jubilar"
  status := .vigente
  category := .jubilacionFondos
  summary := "Si fallece un trabajador en goce de pensión jubilar, sus herederos tienen derecho a recibir durante 1 año una pensión igual a la que percibía el causante según Riesgos del Trabajo."
  monetaryUnit := .none
  threshold := some {
    metric := "years"
    cutoff := 1
    isHeadcountNotFTE := false
    description := "Herederos de jubilado fallecido perciben pensión equivalente durante 1 año"
  }
  citesCT := []
}

/-- Art. 218.- Tabla de coeficientes. -/
def art218 : ArticleRecord := {
  id := "218"
  artNum := 218
  titulo := "Título I"
  heading := "Tabla de coeficientes"
  status := .reformado "CNJ Res. 04-2026 (R.O. 286-S, 18-V-2026): criterio de cálculo del fondo global"
  category := .jubilacionFondos
  summary := "Tabla actuarial de coeficientes de renta vitalicia unitaria anual (edades 39 a 89, de 13,2782 a 0,9473) para regla 1 del Art. 216; CNJ Res. 04-2026 fija aplicación de acuerdos ministeriales al cese."
  monetaryUnit := .none
  threshold := some {
    metric := "age"
    cutoff := 39
    isHeadcountNotFTE := false
    description := "Rango actuarial de edades 39 (13,2782) a 89 (0,9473) para la renta vitalicia del Art. 216"
  }
  citesCT := ["216"]
}

/-- Art. 219.- Exoneración de impuestos. -/
def art219 : ArticleRecord := {
  id := "219"
  artNum := 219
  titulo := "Título I"
  heading := "Exoneración de impuestos"
  status := .vigente
  category := .jubilacionFondos
  summary := "Las pensiones jubilares no están sujetas al pago de impuesto alguno."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-! ## Executable Legal Rules (Arts. 172–218 CT) -/

/-- Art. 172 num. 1 CT: Unjustified abandonment > 3 consecutive days within a monthly period. -/
def rule_art172_abandonmentJustCause (consecutiveAbsentDays : Nat) (withinMonthlyPeriod : Bool) : Bool :=
  withinMonthlyPeriod && consecutiveAbsentDays > 3

/-- Art. 172 num. 6 CT: Justified IESS complaint grants 2 years of job stability in permanent work. -/
def rule_art172_6_justifiedIessStabilityYears (justifiedComplaint : Bool) : Nat :=
  if justifiedComplaint then 2 else 0

/-- Art. 174 num. 1 & Art. 175 CT: Non-professional illness protected up to 1 year (365 days), excluding drunkenness/brawls. -/
def rule_art174_nonProfIllnessProtected (illnessDays : Nat) (isDrunkennessOrProvokedBrawl : Bool) : Bool :=
  !isDrunkennessOrProvokedBrawl && illnessDays ≤ 365

/-- Art. 176 CT: Recovered worker must return within 30 days and not have worked non-occasionally elsewhere. -/
def rule_art176_reinstatementRightPreserved
    (daysSinceRecovery : Nat) (workedNonOccasionallyElsewhere : Bool) : Bool :=
  !workedNonOccasionallyElsewhere && daysSinceRecovery ≤ 30

/-- Art. 177 CT: Written illness notice to employer & inspector within first 3 days. -/
def rule_art177_illnessNoticeTimely (daysSinceOnset : Nat) (notifiedBothInWriting : Bool) : Bool :=
  notifiedBothInWriting && daysSinceOnset ≤ 3

/-- Art. 179 CT: Indemnity for refusing to receive recovered worker = 6 months of remuneration. -/
def rule_art179_refusalToRehireIndemnity (monthlyWage : Cents) : Cents :=
  monthlyWage * 6

/-- Art. 184 CT: Desahucio requires ≥ 15 days written notice unless employer expressly accepts shorter term. -/
def rule_art184_desahucioNoticeValid (noticeDays : Nat) (employerAcceptedReduction : Bool) : Bool :=
  employerAcceptedReduction || noticeDays ≥ 15

/-- Art. 185 CT: Desahucio / mutual-agreement bonus = 25% of last monthly remuneration per complete year of service. -/
def rule_art185_desahucioBonus (lastMonthlyWage : Cents) (completeYears : Nat) : Cents :=
  applyBps lastMonthlyWage 2500 * completeYears

/-- Art. 185 CT: Statutory deadline (days) to liquidate desahucio bonus and benefits. -/
def rule_art185_liquidationDeadlineDays : Nat := 15

/-- Art. 187 CT: Union leader dismissal-inefficacy protection lasts term + 1 year (12 months). -/
def rule_art187_unionProtectionMonths (termMonths : Nat) : Nat :=
  termMonths + 12

/--
Art. 188 CT: Unfair dismissal (*despido intempestivo*) statutory indemnity:
- `effectiveYears = yearsServed + (if hasFraction then 1 else 0)`
- Up to 3 years: `3 * monthlyWage`
- More than 3 years: `min effectiveYears 25 * monthlyWage` (capped at 25 months).
-/
def rule_art188_unfairDismissalIndemnity
    (monthlyWage : Cents) (yearsServed : Nat) (hasFraction : Bool) : Cents :=
  let effectiveYears := if hasFraction then yearsServed + 1 else yearsServed
  if effectiveYears ≤ 3 then
    3 * monthlyWage
  else
    min effectiveYears 25 * monthlyWage

/-- Art. 188 CT: Workers dismissed with ≥ 20 and < 25 years receive proportional patronal pension. -/
def rule_art188_proportionalPensionEligible (yearsServed : Nat) : Bool :=
  20 ≤ yearsServed && yearsServed < 25

/-- Art. 188 CT + CNJ Res. 02-2025: Use the best of previous month or dismissal month wage. -/
def rule_art188_bestLastWage (prevMonthWage dismissalMonthWage : Cents) : Cents :=
  max prevMonthWage dismissalMonthWage

/-- Art. 188 CT: Employer who ratifies written dismissal must deposit indemnity within 48 hours. -/
def rule_art188_ratifiedDismissalDepositHours : Nat := 48

/-- Art. 190 CT: Worker abandoning without desahucio owes employer 15 days (50% of monthly) remuneration. -/
def rule_art190_workerAbandonmentIndemnity (monthlyWage : Cents) : Cents :=
  applyBps monthlyWage 5000

/-- Art. 192 CT: Unconsented role change treated as unfair dismissal if claimed within 60 days (except firefighters). -/
def rule_art192_roleChangeClaimValid (daysSinceOrder : Nat) (isFirefighter : Bool) : Bool :=
  !isFirefighter && daysSinceOrder ≤ 60

/-- Art. 193 CT: Business liquidation requires 30-day advance notice; 1-year rehire duty on reopening. -/
def rule_art193_liquidationNoticeDays : Nat := 30
def rule_art193_reopenRehireWindowDays : Nat := 365

/-- Art. 195 CT: Worker delaying piece/work contract owes 1% of agreed price per day of delay. -/
def rule_art195_contractorDelayDeduction (agreedPrice : Cents) (delayDays : Nat) : Cents :=
  applyBps agreedPrice (100 * delayDays)

/-- Art. 195.2 CT: Action for ineffective dismissal must be filed within 30 days. -/
def rule_art195_2_ineffectiveActionTimely (daysSinceDismissal : Nat) : Bool :=
  daysSinceDismissal ≤ 30

/-- Art. 195.3 CT: Reinstatement unpaid wages carry a 10% surcharge. -/
def rule_art195_3_reinstatementUnpaidWithSurcharge (unpaidWages : Cents) : Cents :=
  unpaidWages + applyBps unpaidWages 1000

/-- Art. 195.3 CT: Worker declining reinstatement (or discriminatory dismissal) receives 1 year additional pay. -/
def rule_art195_3_extraOneYearIndemnity (monthlyWage : Cents) : Cents :=
  monthlyWage * 12

/-- Art. 196 & Art. 197 CT: Reserve fund requires > 1 year of service; 1 monthly wage per complete year after year 1. -/
def rule_art196_reserveFundEntitled (daysServed : Nat) : Bool :=
  daysServed > 365

def rule_art196_reserveFundTotal (monthlyWage : Cents) (completeYears : Nat) : Cents :=
  if completeYears ≤ 1 then 0 else monthlyWage * (completeYears - 1)

/-- Art. 202 CT: Direct reserve fund payout to non-IESS worker carries 6% annual interest, plus 50% surcharge if judicially collected. -/
def rule_art202_directReserveFundPayout
    (principal : Cents) (yearsAccrued : Nat) (judicialCollectionWon : Bool) : Cents :=
  let withInterest := principal + applyBps principal (600 * yearsAccrued)
  if judicialCollectionWon then withInterest + applyBps principal 5000 else withInterest

/-- Art. 207 CT: Interest rate on employer mortgage loans from reserve fund cannot exceed 6% (600 bps) annually. -/
def rule_art207_mortgageInterestRateValid (annualRateBps : Bps) : Bool :=
  annualRateBps ≤ 600

/-- Art. 208 CT: Unpaid 3 dividends triggers caducity of mortgage life insurance and loan termination. -/
def rule_art208_insuranceCaducityTriggered (unpaidDividends : Nat) : Bool :=
  unpaidDividends ≥ 3

/-- Art. 212 & Art. 213 CT: On separation with mortgage debt, at least 10% (1000 bps) reduces debt, rest goes to worker. -/
def rule_art212_reserveSplitOnSeparation
    (reserveBalance : Cents) (customDebtBps : Bps) : Cents × Cents :=
  let effectiveBps := min 10000 (max 1000 customDebtBps)
  let toDebt := applyBps reserveBalance effectiveBps
  (toDebt, reserveBalance - toDebt)

/-- Art. 216 CT: Patronal retirement requires ≥ 25 years of continuous or interrupted service. -/
def rule_art216_patronalRetirementEligible (yearsServed : Nat) : Bool :=
  yearsServed ≥ 25

/-- Art. 216 rule 1 & final paras CT: Net *haber individual de jubilación* (in cents). -/
def rule_art216_netHaberIndividual
    (reserveFundCents avgAnnualWageLast5Yrs : Cents)
    (yearsServed : Nat)
    (employerIessContributionsAndReserveCents : Cents) : Cents :=
  let fivePctPart := applyBps avgAnnualWageLast5Yrs 500 * yearsServed
  let grossHaber := reserveFundCents + fivePctPart
  grossHaber - employerIessContributionsAndReserveCents

/--
Art. 216 rule 2 CT + CNJ Res. 07-2021: Monthly patronal pension (in cents), bounded below by
frozen nominal `$30` (single) or `$20` (double) and above by worker's last-year average monthly wage.
`coeffTenThousandths` is the Art. 218 coefficient scaled by `10000` (e.g. `132782` for `13.2782`).
-/
def rule_art216_monthlyPension
    (netHaber : Cents)
    (coeffTenThousandths : Nat)
    (avgLastYearMonthlyWage : Cents)
    (hasDoublePension : Bool) : Cents :=
  let floorCents : Cents := if hasDoublePension then 2000 else 3000
  if coeffTenThousandths = 0 then
    min avgLastYearMonthlyWage floorCents
  else
    let annualPension := (netHaber * 10000) / coeffTenThousandths
    let rawMonthly := annualPension / 12
    min avgLastYearMonthlyWage (max floorCents rawMonthly)

/-- Art. 216 rule 3 CT: Statutory minimum for lump-sum global fund = 50% of sectoral SBU/salary × years served. -/
def rule_art216_3_globalFundFloor (sectoralMinMonthlyWage : Cents) (yearsServed : Nat) : Cents :=
  applyBps sectoralMinMonthlyWage 5000 * yearsServed

/-- Art. 217 CT: Deceased pensioner's heirs receive the pension for 1 year (12 months). -/
def rule_art217_heirsPensionMonths : Nat := 12

/-- Art. 218 CT: Exact Anexo 1 actuarial coefficient table (ages 39–89, scaled by 10000). -/
def rule_art218_coefficientTenThousandths (age : Nat) : Option Nat :=
  match age with
  | 39 => some 132782
  | 40 => some 129547
  | 41 => some 126232
  | 42 => some 122863
  | 43 => some 119424
  | 44 => some 115919
  | 45 => some 112374
  | 46 => some 108753
  | 47 => some 105084
  | 48 => some 101378
  | 49 => some 97658
  | 50 => some 93930
  | 51 => some 90223
  | 52 => some 86544
  | 53 => some 82881
  | 54 => some 79218
  | 55 => some 75553
  | 56 => some 71884
  | 57 => some 68236
  | 58 => some 64622
  | 59 => some 61110
  | 60 => some 57728
  | 61 => some 54525
  | 62 => some 51468
  | 63 => some 48620
  | 64 => some 45940
  | 65 => some 43412
  | 66 => some 40991
  | 67 => some 38731
  | 68 => some 36622
  | 69 => some 34663
  | 70 => some 32849
  | 71 => some 31195
  | 72 => some 29731
  | 73 => some 28502
  | 74 => some 27412
  | 75 => some 26455
  | 76 => some 25596
  | 77 => some 24819
  | 78 => some 24115
  | 79 => some 23418
  | 80 => some 22787
  | 81 => some 22139
  | 82 => some 21384
  | 83 => some 20704
  | 84 => some 19633
  | 85 => some 18350
  | 86 => some 16842
  | 87 => some 14769
  | 88 => some 12141
  | 89 => some 9473
  | _  => none

/-- Complete ordered list of all 54 articles in Título I, Caps. IX–XI (Arts. 169–219). -/
def articles : List ArticleRecord :=
  [ art169, art170, art171, art172, art173, art174, art175, art176, art177, art178
  , art179, art180, art181, art182, art183, art184, art185, art186, art187, art188
  , art189, art190, art191, art192, art193, art194, art195, art195_1, art195_2, art195_3
  , art196, art197, art198, art199, art200, art201, art202, art203, art204, art205
  , art206, art207, art208, art209, art210, art211, art212, art213, art214, art215
  , art216, art217, art218, art219
  ]

/-! ## Verified Theorems (kernel-checked, zero incomplete proofs) -/

theorem count_exact : articles.length = 54 := by decide

theorem unique_ids : hasUniqueIds articles = true := by decide

theorem active_and_derogated_counts :
    (activeArticles articles).length = 51 ∧ (derogatedArticles articles).length = 3 := by
  decide

/-- Art. 180 CT still cites "el artículo siguiente" (Art. 181), repealed by Ley s/n (20-IV-2015). -/
theorem broken_ref_art180_to_derogated_art181 :
    brokenDerogatedRefs articles = [("180", "181")] := by
  decide

/-- Art. 188 CT enforces a hard 25-month indemnity ceiling at 25+ years of service. -/
theorem art188_capped_at_25_months {wage : Cents} {y : Nat} (h : 25 ≤ y) :
    rule_art188_unfairDismissalIndemnity wage y false = 25 * wage := by
  unfold rule_art188_unfairDismissalIndemnity
  have hgt : ¬(y ≤ 3) := Nat.not_le.mpr (Nat.lt_of_lt_of_le (by decide : 3 < 25) h)
  simp [hgt, Nat.min_eq_right h]

/-- Art. 188 CT proportional patronal pension window covers exactly [20, 25) years. -/
theorem art188_proportional_pension_window :
    rule_art188_proportionalPensionEligible 19 = false ∧
    rule_art188_proportionalPensionEligible 20 = true ∧
    rule_art188_proportionalPensionEligible 24 = true ∧
    rule_art188_proportionalPensionEligible 25 = false := by
  decide

/-- Art. 216 CT ($30 / $20 monthly floor) is the sole frozen nominal-USD rule in Caps. IX–XI. -/
theorem art216_sole_frozen_nominal_floor :
    legacyNominalArticles articles = [art216] := by
  decide

/-- Art. 212 & Art. 213 CT: Debt amortization plus worker payout always equals total reserve balance. -/
theorem art212_split_conserves_balance (balance : Cents) (customBps : Bps) :
    let (debt, worker) := rule_art212_reserveSplitOnSeparation balance customBps
    debt + worker = balance := by
  simp only [rule_art212_reserveSplitOnSeparation]
  have hle : applyBps balance (min 10000 (max 1000 customBps)) ≤ balance := by
    calc applyBps balance (min 10000 (max 1000 customBps))
        ≤ applyBps balance 10000 := applyBps_mono_rate balance (Nat.min_le_left 10000 _)
      _ = balance := applyBps_full balance
  exact Nat.add_sub_cancel' hle

/-- Art. 218 CT: Actuarial coefficients strictly decrease with age from 39 to 89. -/
theorem art218_coefficients_strictly_decreasing :
    (List.range 50).all (fun i =>
      match rule_art218_coefficientTenThousandths (39 + i),
            rule_art218_coefficientTenThousandths (40 + i) with
      | some c1, some c2 => c2 < c1
      | _, _ => false) = true := by
  decide

end EcuadorLaborLaw.Corpus.TituloI_Cap9_11
