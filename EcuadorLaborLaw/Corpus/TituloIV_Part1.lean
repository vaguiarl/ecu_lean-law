import EcuadorLaborLaw.Corpus.Schema

/-!
# Código del Trabajo — Título IV (Parte 1): Riesgos del Trabajo — Accidentes, Enfermedades e Indemnizaciones (Arts. 347–393)

Line-by-line formalization of all **47 articles** (Arts. 347 through 393) of Ecuador's
*Código del Trabajo* (Codificación No. 2005-017, updated through Suplemento del Registro
Oficial No. 286, 18-V-2026).
Pure law: zero exogenous economic models.
-/

namespace EcuadorLaborLaw.Corpus.TituloIV_Part1

/-! ## Capítulo I: Determinación de los Riesgos y de la Responsabilidad del Empleador (Arts. 347–358) -/

/-- Art. 347.- Riesgos del trabajo. -/
def art347 : ArticleRecord := {
  id := "347"
  artNum := 347
  titulo := "Título IV"
  heading := "Riesgos del trabajo"
  status := .vigente
  category := .definicion
  summary := "Riesgos del trabajo son las eventualidades dañosas a que está sujeto el trabajador por su actividad; comprenden enfermedades profesionales y accidentes."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 348.- Accidente de trabajo. -/
def art348 : ArticleRecord := {
  id := "348"
  artNum := 348
  titulo := "Título IV"
  heading := "Accidente de trabajo"
  status := .vigente
  category := .definicion
  summary := "Accidente de trabajo es todo suceso imprevisto y repentino que ocasiona lesión corporal o perturbación funcional con ocasión o por consecuencia del trabajo por cuenta ajena."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 349.- Enfermedades profesionales. -/
def art349 : ArticleRecord := {
  id := "349"
  artNum := 349
  titulo := "Título IV"
  heading := "Enfermedades profesionales"
  status := .vigente
  category := .definicion
  summary := "Enfermedades profesionales son las afecciones agudas o crónicas causadas directamente por el ejercicio de la profesión o labor y que producen incapacidad."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 350.- Derecho a indemnización. -/
def art350 : ArticleRecord := {
  id := "350"
  artNum := 350
  titulo := "Título IV"
  heading := "Derecho a indemnización"
  status := .vigente
  category := .riesgosTrabajo
  summary := "El derecho a la indemnización por riesgos del trabajo comprende a toda clase de trabajadores, salvo lo dispuesto en el artículo 353."
  monetaryUnit := .none
  threshold := none
  citesCT := ["353"]
}

/-- Art. 351.- Indemnización a servidores públicos. -/
def art351 : ArticleRecord := {
  id := "351"
  artNum := 351
  titulo := "Título IV"
  heading := "Indemnización a servidores públicos"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Estado, municipios y entidades públicas indemnizan a sus servidores por riesgos inherentes al cargo o en comisiones de servicio; excluye militares e incluye personal de sanidad y salud pública."
  monetaryUnit := .none
  threshold := none
  citesCT := ["350"]
}

/-- Art. 352.- Derechos de los deudos. -/
def art352 : ArticleRecord := {
  id := "352"
  artNum := 352
  titulo := "Título IV"
  heading := "Derechos de los deudos"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Deudos de médicos, estudiantes de medicina, enfermeras y personal asistencial del Estado que fallezcan o sufran lesiones por contagio infectocontagioso en ejercicio del cargo tienen derecho a reclamar indemnización."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 353.- Indemnizaciones a cargo del empleador. -/
def art353 : ArticleRecord := {
  id := "353"
  artNum := 353
  titulo := "Título IV"
  heading := "Indemnizaciones a cargo del empleador"
  status := .vigente
  category := .riesgosTrabajo
  summary := "El empleador cubre las indemnizaciones y prestaciones de este Título cuando el trabajador no esté comprendido y protegido por el régimen del Seguro Social, salvo las exenciones del artículo 354."
  monetaryUnit := .none
  threshold := none
  citesCT := ["354"]
}

/-- Art. 354.- Exención de responsabilidad. -/
def art354 : ArticleRecord := {
  id := "354"
  artNum := 354
  titulo := "Título IV"
  heading := "Exención de responsabilidad"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Exime al empleador si hubo dolo o culpa grave exclusiva de la víctima, fuerza mayor extraña al trabajo, o dolo/culpa grave del derechohabiente (solo respecto de éste); prueba a cargo del empleador."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 355.- Imprudencia profesional. -/
def art355 : ArticleRecord := {
  id := "355"
  artNum := 355
  titulo := "Título IV"
  heading := "Imprudencia profesional"
  status := .vigente
  category := .riesgosTrabajo
  summary := "La imprudencia profesional, derivada de la confianza que inspira el ejercicio habitual del trabajo, no exime de responsabilidad al empleador."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 356.- Seguro facultativo. -/
def art356 : ArticleRecord := {
  id := "356"
  artNum := 356
  titulo := "Título IV"
  heading := "Seguro facultativo"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Para trabajadores no sujetos al Seguro Social Obligatorio de Riesgos, el empleador puede contratar seguro facultativo con indemnizaciones no inferiores al Código; si no surte efecto, subsiste su responsabilidad."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 357.- Responsabilidad de terceros. -/
def art357 : ArticleRecord := {
  id := "357"
  artNum := 357
  titulo := "Título IV"
  heading := "Responsabilidad de terceros"
  status := .vigente
  category := .riesgosTrabajo
  summary := "La víctima o derechohabientes pueden reclamar indemnización total a terceros causantes según derecho común, liberando al empleador en lo pagado; si no accionan en 30 días, el empleador puede demandar a su costa."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 30
    isHeadcountNotFTE := false
    description := "Plazo de 30 días desde el accidente tras el cual el empleador puede ejercer la acción contra terceros causantes"
  }
  citesCT := []
}

/-- Art. 358.- Sujeción al derecho común. -/
def art358 : ArticleRecord := {
  id := "358"
  artNum := 358
  titulo := "Título IV"
  heading := "Sujeción al derecho común"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Toda reclamación de daños y perjuicios por hechos no comprendidos en las disposiciones de este Título queda sujeta al derecho común."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-! ## Capítulo II: De los Accidentes (Arts. 359–362) -/

/-- Art. 359.- Indemnizaciones por accidente de trabajo. -/
def art359 : ArticleRecord := {
  id := "359"
  artNum := 359
  titulo := "Título IV"
  heading := "Indemnizaciones por accidente de trabajo"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Distingue cuatro consecuencias indemnizables del accidente de trabajo: 1) muerte; 2) incapacidad permanente y absoluta; 3) disminución permanente de capacidad; y 4) incapacidad temporal."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 360.- Incapacidad permanente y absoluta. -/
def art360 : ArticleRecord := {
  id := "360"
  artNum := 360
  titulo := "Título IV"
  heading := "Incapacidad permanente y absoluta"
  status := .vigente
  category := .definicion
  summary := "Enumera lesiones de incapacidad permanente absoluta: pérdida de extremidades o movimiento, ceguera total, pérdida de un ojo con ≤50% en el otro, baja visual ≥75% en ambos, enajenación, daño orgánico o epilepsia grave."
  monetaryUnit := .none
  threshold := some {
    metric := "pct_bps"
    cutoff := 7500
    isHeadcountNotFTE := false
    description := "Disminución visual del 75% en ambos ojos (o ≤50% de agudeza en el ojo restante) configura incapacidad permanente y absoluta"
  }
  citesCT := []
}

/-- Art. 361.- Disminución permanente. -/
def art361 : ArticleRecord := {
  id := "361"
  artNum := 361
  titulo := "Título IV"
  heading := "Disminución permanente"
  status := .vigente
  category := .definicion
  summary := "Producen disminución permanente de la capacidad para el trabajo las lesiones detalladas en el cuadro valorativo de disminución de capacidad para el trabajo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 362.- Incapacidad temporal. -/
def art362 : ArticleRecord := {
  id := "362"
  artNum := 362
  titulo := "Título IV"
  heading := "Incapacidad temporal"
  status := .vigente
  category := .definicion
  summary := "Ocasiona incapacidad temporal toda lesión curada dentro del plazo de un año de producida y que deja al trabajador capacitado para su trabajo habitual."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 365
    isHeadcountNotFTE := false
    description := "Lesión curada dentro del plazo de 1 año (365 días) que deja apto al trabajador para su labor habitual"
  }
  citesCT := []
}

/-! ## Capítulo III: De las Enfermedades Profesionales (Arts. 363–364) -/

/-- Art. 363.- Clasificación. -/
def art363 : ArticleRecord := {
  id := "363"
  artNum := 363
  titulo := "Título IV"
  heading := "Clasificación"
  status := .reformado "Ley Orgánica de Apoyo Humanitario, Disp. Ref. 2da (R.O. 229-S, 22-VI-2020): agrega num. 4 (síndromes respiratorios agudos virales)"
  category := .definicion
  summary := "Clasifica enfermedades profesionales en cuatro grupos: infecciosas/parasitarias (silicosis, tuberculosis, etc.), vista y oído, afecciones químicas/físicas y síndromes respiratorios virales (agregado 2020)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 364.- Otras enfermedades profesionales. -/
def art364 : ArticleRecord := {
  id := "364"
  artNum := 364
  titulo := "Título IV"
  heading := "Otras enfermedades profesionales"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "También son enfermedades profesionales las determinadas por la Comisión Calificadora de Riesgos, cuyo dictamen revisa la Comisión Central sin que quepa recurso alguno contra sus informes."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-! ## Capítulo IV: De las Indemnizaciones — Parágrafo 1ro: Accidentes (Arts. 365–375) -/

/-- Art. 365.- Asistencia en caso de accidente. -/
def art365 : ArticleRecord := {
  id := "365"
  artNum := 365
  titulo := "Título IV"
  heading := "Asistencia en caso de accidente"
  status := .vigente
  category := .obligacionEmpleador
  summary := "El empleador debe prestar sin reembolso asistencia médica, quirúrgica y farmacéutica hasta que el trabajador pueda volver al trabajo o sea declarado en incapacidad permanente sin requerir atención médica."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 366.- Aparatos de prótesis y ortopedia. -/
def art366 : ArticleRecord := {
  id := "366"
  artNum := 366
  titulo := "Título IV"
  heading := "Aparatos de prótesis y ortopedia"
  status := .vigente
  category := .obligacionEmpleador
  summary := "El empleador está obligado a la provisión y renovación normal de los aparatos de prótesis y ortopedia estimados necesarios en razón de la lesión sufrida."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 367.- Cálculo de indemnizaciones para el trabajador no afiliado al IESS. -/
def art367 : ArticleRecord := {
  id := "367"
  artNum := 367
  titulo := "Título IV"
  heading := "Cálculo de indemnizaciones para el trabajador no afiliado al IESS"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Sustituye los Arts. 369–373, en lo aplicable, por las normas vigentes del IESS al momento del accidente cuando el trabajador no estuviere afiliado ni gozare de prestaciones del Instituto."
  monetaryUnit := .none
  threshold := none
  citesCT := ["369", "370", "371", "372", "373"]
}

/-- Art. 368.- Presunción del lugar de trabajo. -/
def art368 : ArticleRecord := {
  id := "368"
  artNum := 368
  titulo := "Título IV"
  heading := "Presunción del lugar de trabajo"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Para trabajadores no afiliados al IESS se presumen ocurridos en el lugar de trabajo los accidentes o muertes in itinere (domicilio-trabajo y viceversa) y se calculan como si estuvieren afiliados."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 369.- Muerte por accidente de trabajo. -/
def art369 : ArticleRecord := {
  id := "369"
  artNum := 369
  titulo := "Título IV"
  heading := "Muerte por accidente de trabajo"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Indemnización por muerte: 4 años de salario si fallece en ≤180 días; 2/3 tras 180 días; 1/2 entre >365 días y <2 años (salvo prueba de causa extraña); tras 2 años solo procede incapacidad pendiente."
  monetaryUnit := .wageMultiple 480000
  threshold := some {
    metric := "days"
    cutoff := 180
    isHeadcountNotFTE := false
    description := "Ventana de fallecimiento desde el accidente: ≤180 días (100% de 4 años = 48 meses), 181–365 días (2/3), 366–729 días (1/2), ≥2 años (0)"
  }
  citesCT := []
}

/-- Art. 370.- Indemnización por incapacidad permanente. -/
def art370 : ArticleRecord := {
  id := "370"
  artNum := 370
  titulo := "Título IV"
  heading := "Indemnización por incapacidad permanente"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Por incapacidad absoluta y permanente para todo trabajo, la indemnización consiste en el sueldo o salario total de 4 años (48 meses) o una renta vitalicia del 66% de la última remuneración mensual."
  monetaryUnit := .wageMultiple 480000
  threshold := some {
    metric := "pct_bps"
    cutoff := 6600
    isHeadcountNotFTE := false
    description := "Capital de 4 años de sueldo (48 meses) o renta vitalicia alternativa del 66% de la última remuneración mensual"
  }
  citesCT := []
}

/-- Art. 371.- Indemnización por disminución permanente. -/
def art371 : ArticleRecord := {
  id := "371"
  artNum := 371
  titulo := "Título IV"
  heading := "Indemnización por disminución permanente"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Se paga el porcentaje del cuadro valorativo sobre 4 años de salario entre mínimo y máximo según edad, reeducación y prótesis; con ≥3 hijos menores o ≥3 hijas solteras a cargo se aplica el porcentaje máximo."
  monetaryUnit := .wageMultiple 480000
  threshold := some {
    metric := "dependents"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "Con ≥3 hijos menores o ≥3 hijas solteras a cargo se paga el porcentaje máximo del cuadro valorativo sobre 4 años de salario"
  }
  citesCT := []
}

/-- Art. 372.- Modificación de los porcentajes. -/
def art372 : ArticleRecord := {
  id := "372"
  artNum := 372
  titulo := "Título IV"
  heading := "Modificación de los porcentajes"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Los porcentajes del cuadro valorativo de disminución de capacidad sufren las reducciones o aumentos establecidos en los artículos 374, 385 y 398."
  monetaryUnit := .none
  threshold := none
  citesCT := ["374", "385", "398"]
}

/-- Art. 373.- Indemnización por incapacidad temporal. -/
def art373 : ArticleRecord := {
  id := "373"
  artNum := 373
  titulo := "Título IV"
  heading := "Indemnización por incapacidad temporal"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Paga 75% de la remuneración del accidente hasta por 1 año, por semanas o meses vencidos; desde los 6 meses cabe revisión médica cada 3 meses para continuar tratamiento o declarar incapacidad permanente."
  monetaryUnit := .wageMultiple 7500
  threshold := some {
    metric := "days"
    cutoff := 365
    isHeadcountNotFTE := false
    description := "75% de la remuneración hasta por 1 año; revisión médica posible a partir de los 6 meses y repetible cada 3 meses"
  }
  citesCT := []
}

/-- Art. 374.- Accidente en trabajo ocasional. -/
def art374 : ArticleRecord := {
  id := "374"
  artNum := 374
  titulo := "Título IV"
  heading := "Accidente en trabajo ocasional"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Si el accidente ocurre en un trabajo ocasional que por su índole deba realizarse en menos de seis días, el empleador puede obtener del juez una rebaja de la indemnización no mayor al 50%."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 6
    isHeadcountNotFTE := false
    description := "Trabajo ocasional de duración <6 días habilita rebaja judicial de hasta el 50% de la indemnización"
  }
  citesCT := []
}

/-- Art. 375.- Revisión de la disminución permanente parcial. -/
def art375 : ArticleRecord := {
  id := "375"
  artNum := 375
  titulo := "Título IV"
  heading := "Revisión de la disminución permanente parcial"
  status := .vigente
  category := .prescripcionPlazo
  summary := "Declarada una disminución permanente parcial para el trabajo, si ésta aumentare, puede ser revisada a pedido del trabajador dentro del plazo de un año desde dicha declaración."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 365
    isHeadcountNotFTE := false
    description := "Plazo de 1 año desde la declaración de disminución permanente parcial para solicitar revisión por agravamiento"
  }
  citesCT := []
}

/-! ## Capítulo IV — Parágrafo 2do: Enfermedades Profesionales (Art. 376) -/

/-- Art. 376.- Indemnización por enfermedad profesional. -/
def art376 : ArticleRecord := {
  id := "376"
  artNum := 376
  titulo := "Título IV"
  heading := "Indemnización por enfermedad profesional"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Aplica iguales indemnizaciones que por accidente si la enfermedad consta en Art. 363 o la califica la Comisión; excluye enfermedad previa, y si es gradual varios empleadores responden proporcionalmente al tiempo."
  monetaryUnit := .none
  threshold := none
  citesCT := ["363"]
}

/-! ## Capítulo IV — Parágrafo 3ro: Disposiciones Comunes Relativas a las Indemnizaciones (Arts. 377–393) -/

/-- Art. 377.- Derecho a indemnización por accidente o enfermedad profesional. -/
def art377 : ArticleRecord := {
  id := "377"
  artNum := 377
  titulo := "Título IV"
  heading := "Derecho a indemnización por accidente o enfermedad profesional"
  status := .vigente
  category := .riesgosTrabajo
  summary := "En caso de fallecimiento del trabajador por accidente o enfermedad profesional, tienen derecho a la indemnización sus herederos en el orden, proporción y límites de la sucesión intestada civil, salvo Art. 378."
  monetaryUnit := .none
  threshold := none
  citesCT := ["378"]
}

/-- Art. 378.- Falta de derecho a indemnización. -/
def art378 : ArticleRecord := {
  id := "378"
  artNum := 378
  titulo := "Título IV"
  heading := "Falta de derecho a indemnización"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Excluye: varón >18 (salvo incapacidad total y sin bienes; >60 se presume incapaz), descendientes casadas, viuda separada por culpa ≥3 años, madre que abandonó, hermanas sin dependencia ≥1 año y nietos mantenidos."
  monetaryUnit := .none
  threshold := some {
    metric := "age"
    cutoff := 18
    isHeadcountNotFTE := false
    description := "Exclusión del varón >18 años (presunción de incapacidad >60 años); separación de viuda ≥3 años; dependencia de hermanas ≥1 año"
  }
  citesCT := []
}

/-- Art. 379.- Falta de herederos. -/
def art379 : ArticleRecord := {
  id := "379"
  artNum := 379
  titulo := "Título IV"
  heading := "Falta de herederos"
  status := .vigente
  category := .riesgosTrabajo
  summary := "A falta de herederos o si ninguno tuviere derecho, la indemnización corresponde a quienes comprueben haber dependido económicamente del fallecido, en proporción a su dependencia."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 380.- Libre apreciación de pruebas sobre el estado civil. -/
def art380 : ArticleRecord := {
  id := "380"
  artNum := 380
  titulo := "Título IV"
  heading := "Libre apreciación de pruebas sobre el estado civil"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Los jueces pueden prescindir de normas comunes sobre prueba del estado civil y apreciar libremente el parentesco o identidad, incluyendo filiación extramatrimonial sin reconocimiento formal del Código Civil."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 381.- Capacidad de padres menores de edad. -/
def art381 : ArticleRecord := {
  id := "381"
  artNum := 381
  titulo := "Título IV"
  heading := "Capacidad de padres menores de edad"
  status := .reformado "Ley 2006-39, Arts. 22 y 23 (R.O. 250, 13-IV-2006): capacidad de padres menores de 15 años y dictamen del Juez de la Niñez y Adolescencia"
  category := .riesgosTrabajo
  summary := "Padres menores de 15 años son plenamente capaces para accionar por sí o por sus hijos; madre menor representa sin guardador; padre o cuidador de hecho puede actuar; juez decide previo dictamen de Niñez y Adolescencia."
  monetaryUnit := .none
  threshold := some {
    metric := "age"
    cutoff := 15
    isHeadcountNotFTE := false
    description := "Padre o madre menores de 15 años se consideran plenamente capaces para acciones de este Título"
  }
  citesCT := ["380"]
}

/-- Art. 382.- Pensiones vitalicias. -/
def art382 : ArticleRecord := {
  id := "382"
  artNum := 382
  titulo := "Título IV"
  heading := "Pensiones vitalicias"
  status := .vigente
  category := .riesgosTrabajo
  summary := "El empleador puede sustituir el capital del Art. 369 inc. 1 por pensión vitalicia del 40% de la última remuneración si la reserva al contestar y garantiza; cesa al casarse la beneficiaria o a los 18 años sin incapacidad."
  monetaryUnit := .wageMultiple 4000
  threshold := some {
    metric := "pct_bps"
    cutoff := 4000
    isHeadcountNotFTE := false
    description := "Pensión vitalicia sustitutiva del 40% de la última remuneración; cesa por matrimonio de beneficiaria o a los 18 años si no es incapaz"
  }
  citesCT := ["369", "377", "379"]
}

/-- Art. 383.- Pago íntegro de las indemnizaciones. -/
def art383 : ArticleRecord := {
  id := "383"
  artNum := 383
  titulo := "Título IV"
  heading := "Pago íntegro de las indemnizaciones"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Las indemnizaciones por fallecimiento, incapacidad absoluta o disminución de capacidad se cubren íntegramente, sin deducir remuneraciones ni gastos de curación pagados antes de la muerte o declaratoria."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 384.- Falta de derecho de los deudos. -/
def art384 : ArticleRecord := {
  id := "384"
  artNum := 384
  titulo := "Título IV"
  heading := "Falta de derecho de los deudos"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Si el trabajador ya indemnizado por incapacidad absoluta fallece a consecuencia del mismo accidente o enfermedad profesional, sus deudos no tienen derecho a reclamar indemnización por fallecimiento."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 385.- Reducción del monto de la indemnización. -/
def art385 : ArticleRecord := {
  id := "385"
  artNum := 385
  titulo := "Título IV"
  heading := "Reducción del monto de la indemnización"
  status := .vigente
  category := .riesgosTrabajo
  summary := "El juez puede reducir hasta el 30% la indemnización si se prueba incapacidad económica del empleador, sin perjuicio del Art. 374; concurriendo ambas rebajas, la reducción total no excederá del 50% del capital."
  monetaryUnit := .none
  threshold := some {
    metric := "pct_bps"
    cutoff := 3000
    isHeadcountNotFTE := false
    description := "Rebaja judicial ≤30% por insolvencia patronal; acumulada con rebaja del Art. 374 no excede del 50% del capital"
  }
  citesCT := ["374"]
}

/-- Art. 386.- Denuncia del accidente o de la enfermedad. -/
def art386 : ArticleRecord := {
  id := "386"
  artNum := 386
  titulo := "Título IV"
  heading := "Denuncia del accidente o de la enfermedad"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "El empleador, la víctima, sus representantes o derechohabientes deben denunciar el accidente o enfermedad ante el inspector del trabajo, de forma verbal o escrita."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 387.- Contenido de la denuncia. -/
def art387 : ArticleRecord := {
  id := "387"
  artNum := 387
  titulo := "Título IV"
  heading := "Contenido de la denuncia"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "La denuncia debe detallar causas y circunstancias del hecho, víctimas y ubicación, naturaleza de lesiones, beneficiarios con derecho, remuneración percibida y nombre y domicilio del empleador."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 388.- Comprobación de la veracidad de la denuncia. -/
def art388 : ArticleRecord := {
  id := "388"
  artNum := 388
  titulo := "Título IV"
  heading := "Comprobación de la veracidad de la denuncia"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "El inspector que recibe la denuncia levantará información en el lugar del accidente o donde esté la víctima para comprobar los datos, sentando acta que remitirá a quien corresponda."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 389.- Cuadros estadísticos de accidentes de trabajo. -/
def art389 : ArticleRecord := {
  id := "389"
  artNum := 389
  titulo := "Título IV"
  heading := "Cuadros estadísticos de accidentes de trabajo"
  status := .vigente
  category := .sancionMulta
  summary := "Multa al empleador que no denuncie el accidente dentro de 30 días, entregada al trabajador o deudos (máxima de oficio en juicio); el Dept. de Riesgos del IESS vigila y remite informes médicos bajo sanción."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 30
    isHeadcountNotFTE := false
    description := "Plazo de 30 días desde el accidente para denunciarlo ante el inspector del trabajo bajo sanción de multa a favor de la víctima o deudos"
  }
  citesCT := []
}

/-- Art. 390.- Remuneración anual. -/
def art390 : ArticleRecord := {
  id := "390"
  artNum := 390
  titulo := "Título IV"
  heading := "Remuneración anual"
  status := .vigente
  category := .definicion
  summary := "Remuneración anual es la percibida durante el año anterior al accidente o enfermedad conforme al Art. 95; si no completó el año, se promedia según la remuneración diaria o mensual percibida en el tiempo laborado."
  monetaryUnit := .none
  threshold := none
  citesCT := ["95"]
}

/-- Art. 391.- Remuneración anual en el trabajo a destajo. -/
def art391 : ArticleRecord := {
  id := "391"
  artNum := 391
  titulo := "Título IV"
  heading := "Remuneración anual en el trabajo a destajo"
  status := .vigente
  category := .riesgosTrabajo
  summary := "En el trabajo a destajo la remuneración anual se determina conforme a las reglas del Art. 390 según el trabajador haya laborado un año o menos al servicio del empleador."
  monetaryUnit := .none
  threshold := none
  citesCT := ["390"]
}

/-- Art. 392.- Servicio a dos o más empleadores. -/
def art392 : ArticleRecord := {
  id := "392"
  artNum := 392
  titulo := "Título IV"
  heading := "Servicio a dos o más empleadores"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Cuando el trabajador sirva a dos o más empleadores en distintas horas del día, la remuneración se computará como si todas las ganancias hubiesen sido obtenidas al servicio del empleador del momento del accidente."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 393.- Remuneración que no percibirá en dinero. -/
def art393 : ArticleRecord := {
  id := "393"
  artNum := 393
  titulo := "Título IV"
  heading := "Remuneración que no percibirá en dinero"
  status := .vigente
  category := .riesgosTrabajo
  summary := "La remuneración total o parcialmente en especies se fija por acuerdo o por el juez según valor local de especies y tasa del oficio, siempre que nunca sea inferior al mínimo legal."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-! ## Executable Legal Rules (Arts. 353–393 CT) -/

/-- Art. 353 CT: Employer is directly liable when worker is not protected by IESS and no Art. 354 exemption applies. -/
def rule_art353_employerLiable (protectedByIESS exemptUnder354 : Bool) : Bool :=
  !protectedByIESS && !exemptUnder354

/-- Art. 354 CT: Employer exemption requires victim's intentional/exclusive gross fault or extraneous force majeure. -/
def rule_art354_employerExempt (victimIntentOrGrossFault extraneousForceMajeure : Bool) : Bool :=
  victimIntentOrGrossFault || extraneousForceMajeure

/-- Art. 354 num. 3 CT: A beneficiary who intentionally or by gross fault caused the accident loses their own claim. -/
def rule_art354_beneficiaryExcluded (beneficiaryFault : Bool) : Bool :=
  beneficiaryFault

/-- Art. 355 CT: Habitual professional imprudence never exempts the employer. -/
def rule_art355_imprudenceExemptsEmployer (_habitualConfidenceImprudence : Bool) : Bool :=
  false

/-- Art. 356 CT: Optional insurance discharges the employer only if effective and at least equal to CT levels. -/
def rule_art356_optionalInsuranceDischarges
    (policyEffective : Bool) (policyIndemnityCents statutoryIndemnityCents : Cents) : Bool :=
  policyEffective && statutoryIndemnityCents ≤ policyIndemnityCents

/-- Art. 357 CT: Employer may sue the third-party tortfeasor if claimants have not sued within 30 days. -/
def rule_art357_employerMaySueThirdParty (daysSinceAccident : Nat) (claimantsFiled : Bool) : Bool :=
  !claimantsFiled && 30 < daysSinceAccident

/-- Art. 360 nums. 4–5 CT: Visual impairment constitutes permanent absolute incapacity. -/
def rule_art360_visualAbsoluteIncapacity
    (oneEyeLost : Bool) (otherEyeAcuityPct bothEyesVisualLossPct : Nat) : Bool :=
  (oneEyeLost && otherEyeAcuityPct ≤ 50) || (75 ≤ bothEyesVisualLossPct)

/-- Art. 362 CT: Injury healed within 1 year (365 days) leaving worker fit for habitual work is temporary incapacity. -/
def rule_art362_isTemporaryIncapacity (healingDays : Nat) (fitForHabitualWork : Bool) : Bool :=
  healingDays ≤ 365 && fitForHabitualWork

/-- Art. 367 CT: For non-IESS-affiliated workers, IESS rules substitute Arts. 369–373 in what is applicable. -/
def rule_art367_substitutesIessRules (isAffiliatedToIESS : Bool) : Bool :=
  !isAffiliatedToIESS

/--
Art. 369 CT: Statutory death indemnity schedule (fallback for non-IESS calculation):
- Death `≤ 180` days: 100% of 4 years' annual wage (`4 * annualWageCents`).
- Death `181..365` days (unless supervening extraneous cause proved): `2/3` of 4 years' wage.
- Death `366..729` days (`< 2` years, unless supervening cause proved): `1/2` of 4 years' wage.
- Death `≥ 730` days (`≥ 2` years): `0` death indemnity (only pending incapacity claim).
-/
def rule_art369_deathIndemnityCents
    (annualWageCents : Cents) (daysToDeath : Nat) (superveningCauseProved : Bool) : Cents :=
  let fourYears := 4 * annualWageCents
  if daysToDeath ≤ 180 then
    fourYears
  else if superveningCauseProved then
    0
  else if daysToDeath ≤ 365 then
    (fourYears * 2) / 3
  else if daysToDeath < 730 then
    fourYears / 2
  else
    0

/-- Art. 370 CT: Lump sum for permanent absolute incapacity equals 4 years' annual wage. -/
def rule_art370_permanentAbsoluteCapitalCents (annualWageCents : Cents) : Cents :=
  4 * annualWageCents

/-- Art. 370 CT: Alternative life annuity equals 66% of last monthly remuneration. -/
def rule_art370_permanentAbsoluteAnnuityMonthlyCents (lastMonthlyWageCents : Cents) : Cents :=
  applyBps lastMonthlyWageCents 6600

/-- Art. 371 CT: Having ≥3 minor sons or ≥3 unmarried daughters mandates the maximum valuation table percentage. -/
def rule_art371_tablePctBps
    (minTableBps maxTableBps minorSonsOrUnmarriedDaughters : Nat) : Bps :=
  if 3 ≤ minorSonsOrUnmarriedDaughters then maxTableBps else minTableBps

/-- Art. 371 CT: Permanent diminution lump sum = valuation percentage applied to 4 years' annual wage. -/
def rule_art371_diminutionIndemnityCents (annualWageCents : Cents) (tablePctBps : Bps) : Cents :=
  applyBps (4 * annualWageCents) tablePctBps

/-- Art. 373 CT: Temporary incapacity pays 75% of remuneration at accident, up to 1 year (12 months). -/
def rule_art373_temporaryMonthlyCents (monthlyWageCents : Cents) (monthIndex : Nat) : Cents :=
  if monthIndex ≤ 12 then applyBps monthlyWageCents 7500 else 0

/-- Art. 373 CT: Medical re-evaluation may be requested starting at 6 months. -/
def rule_art373_medicalReviewEligible (monthsSinceStart : Nat) : Bool :=
  6 ≤ monthsSinceStart

/-- Art. 374 CT: Casual work (<6 days) allows judicial reduction capped at 50% (5000 bps). -/
def rule_art374_casualReductionBps (expectedDays : Nat) (requestedReductionBps : Bps) : Bps :=
  if expectedDays < 6 then min requestedReductionBps 5000 else 0

/-- Art. 375 CT: Revision of partial permanent diminution is timely within 1 year (365 days) of declaration. -/
def rule_art375_revisionTimely (daysSinceDeclaration : Nat) : Bool :=
  daysSinceDeclaration ≤ 365

/-- Art. 376 num. 3 CT: Gradual occupational disease indemnity is prorated across employers by exposure days. -/
def rule_art376_proratedEmployerShareCents
    (totalIndemnityCents employerDays totalExposureDays : Nat) : Cents :=
  if totalExposureDays == 0 then 0 else (totalIndemnityCents * employerDays) / totalExposureDays

/-- Art. 378 num. 1 CT: Male heir >18 excluded unless totally/permanently incapacitated (>60 presumed incapacitated) and lacking means. -/
def rule_art378_maleHeirEligible
    (age : Nat) (totallyIncapacitated lacksMeans : Bool) : Bool :=
  age ≤ 18 || ((60 < age || totallyIncapacitated) && lacksMeans)

/-- Art. 378 num. 3 CT: Widow separated by her own fault for ≥3 years loses right to indemnity. -/
def rule_art378_widowEligible (yearsSeparatedByFault : Nat) : Bool :=
  yearsSeparatedByFault < 3

/-- Art. 378 num. 5 CT: Unmarried sister eligible only if dependent on deceased worker for at least 1 year prior. -/
def rule_art378_unmarriedSisterEligible (yearsDependentPrior : Nat) : Bool :=
  1 ≤ yearsDependentPrior

/-- Art. 381 CT: Parents under 15 years old are deemed fully capable for Title IV actions. -/
def rule_art381_minorParentFullCapacity (age : Nat) : Bool :=
  age < 15

/-- Art. 382 CT: Substitute life pension equals 40% of last monthly remuneration. -/
def rule_art382_substitutePensionMonthlyCents (lastMonthlyWageCents : Cents) : Cents :=
  applyBps lastMonthlyWageCents 4000

/-- Art. 382 CT: Life pension ceases if female beneficiary marries or beneficiary reaches 18 without incapacity. -/
def rule_art382_pensionContinues (married : Bool) (age : Nat) (incapacitated : Bool) : Bool :=
  !married && (age < 18 || incapacitated)

/-- Art. 383 CT: Interim wages and medical expenses paid by employer cannot be deducted from final indemnity. -/
def rule_art383_netIndemnityCents (statutoryIndemnityCents _interimWagesAndMedicalCents : Cents) : Cents :=
  statutoryIndemnityCents

/-- Art. 384 CT: Death claim is barred if the worker was already indemnified for absolute incapacity from the same risk. -/
def rule_art384_deathClaimPermitted (alreadyIndemnifiedAbsolute : Bool) : Bool :=
  !alreadyIndemnifiedAbsolute

/-- Art. 385 CT: Economic hardship reduction alone is capped at 30% (3000 bps). -/
def rule_art385_hardshipReductionBps (requestedHardshipBps : Bps) : Bps :=
  min requestedHardshipBps 3000

/-- Art. 385 CT: Combined Art. 374 + Art. 385 reduction cannot exceed 50% (5000 bps) of capital indemnity. -/
def rule_art385_combinedReductionBps
    (expectedDays : Nat) (requestedCasualBps requestedHardshipBps : Bps) : Bps :=
  let casual := rule_art374_casualReductionBps expectedDays requestedCasualBps
  let hardship := rule_art385_hardshipReductionBps requestedHardshipBps
  min (casual + hardship) 5000

/-- Art. 372 CT (integrating Arts. 374, 385 & 398): Apply capped reductions and +50% safety-breach surcharge if applicable. -/
def rule_art372_adjustedIndemnityCents
    (baseCents : Cents) (expectedDays : Nat)
    (requestedCasualBps requestedHardshipBps : Bps) (safetyBreach398 : Bool) : Cents :=
  let redBps := rule_art385_combinedReductionBps expectedDays requestedCasualBps requestedHardshipBps
  let afterReduction := applyBps baseCents (10000 - redBps)
  if safetyBreach398 then applyBps afterReduction 15000 else afterReduction

/-- Art. 389 CT: Accident must be reported to the Labor Inspector within 30 days to avoid fine. -/
def rule_art389_denunciaTimely (daysSinceAccident : Nat) : Bool :=
  daysSinceAccident ≤ 30

/-- Art. 390 CT: Annual remuneration is actual prior-year total, or annualized average if worked <365 days. -/
def rule_art390_annualWageCents (totalEarnedCents daysWorked : Nat) : Cents :=
  if 365 ≤ daysWorked then totalEarnedCents
  else if daysWorked == 0 then 0
  else (totalEarnedCents * 365) / daysWorked

/-- Art. 392 CT: Earnings from all concurrent employers are aggregated into the accident-moment employer's base. -/
def rule_art392_multiEmployerBaseCents
    (accidentEmployerWageCents otherEmployersWageCents : Cents) : Cents :=
  accidentEmployerWageCents + otherEmployersWageCents

/-- Art. 393 CT: Non-monetary remuneration valuation cannot fall below the legal minimum. -/
def rule_art393_inKindValuationValid (valuedCents legalMinimumCents : Cents) : Bool :=
  legalMinimumCents ≤ valuedCents

/-- Complete ordered list of all 47 articles in Título IV (Parte 1: Arts. 347–393). -/
def articles : List ArticleRecord :=
  [ art347, art348, art349, art350, art351, art352, art353, art354, art355, art356
  , art357, art358, art359, art360, art361, art362, art363, art364, art365, art366
  , art367, art368, art369, art370, art371, art372, art373, art374, art375, art376
  , art377, art378, art379, art380, art381, art382, art383, art384, art385, art386
  , art387, art388, art389, art390, art391, art392, art393 ]

/-! ## Verified Theorems (zero placeholders) -/

theorem count_exact : articles.length = 47 := by decide

theorem unique_ids : hasUniqueIds articles = true := by decide

theorem all_active_none_derogated :
    (activeArticles articles).length = 47 ∧ (derogatedArticles articles).length = 0 := by
  decide

/-- Art. 369 CT creates sharp discrete cliffs: at $10,000/yr, death at day 180 pays $40,000, day 181 drops to $26,666.66, day 366 drops to $20,000, and day 730 drops to $0. -/
theorem art369_death_schedule_cliffs :
    rule_art369_deathIndemnityCents (dollars 10000) 180 false = dollars 40000 ∧
    rule_art369_deathIndemnityCents (dollars 10000) 181 false = 2666666 ∧
    rule_art369_deathIndemnityCents (dollars 10000) 366 false = dollars 20000 ∧
    rule_art369_deathIndemnityCents (dollars 10000) 730 false = 0 := by
  decide

/-- Art. 369 CT: Death within 180 days always yields ≥ any post-180-day death indemnity for the same wage. -/
theorem art369_within_180_dominates_later
    (w d1 d2 : Nat) (h1 : d1 ≤ 180) (h2 : 180 < d2) (sc : Bool) :
    rule_art369_deathIndemnityCents w d2 sc ≤ rule_art369_deathIndemnityCents w d1 false := by
  unfold rule_art369_deathIndemnityCents
  have hn2 : ¬ d2 ≤ 180 := Nat.not_le_of_gt h2
  simp [h1, hn2]
  cases sc <;> simp
  split
  · exact Nat.div_le_of_le_mul (by omega)
  · split
    · exact Nat.div_le_self _ 2
    · exact Nat.zero_le _

/-- Art. 385 CT: Even when casual work (<6 days) and employer hardship both apply, combined reduction never exceeds 50% (5000 bps). -/
theorem art385_combined_reduction_capped_at_50pct
    (days cBps hBps : Nat) :
    rule_art385_combinedReductionBps days cBps hBps ≤ 5000 := by
  unfold rule_art385_combinedReductionBps
  exact Nat.min_le_right _ 5000

/-- Art. 371 CT: Reaching the 3-dependent cliff immediately forces the maximum table percentage. -/
theorem art371_three_dependents_cliff (minBps maxBps : Nat) (h : minBps < maxBps) :
    rule_art371_tablePctBps minBps maxBps 2 = minBps ∧
    rule_art371_tablePctBps minBps maxBps 3 = maxBps ∧
    rule_art371_tablePctBps minBps maxBps 2 < rule_art371_tablePctBps minBps maxBps 3 := by
  simp [rule_art371_tablePctBps, h]

/-- Art. 378 CT: Surviving gender asymmetry — an able-bodied 19-year-old son is excluded even when lacking means. -/
theorem art378_able_bodied_adult_son_excluded :
    rule_art378_maleHeirEligible 18 false false = true ∧
    rule_art378_maleHeirEligible 19 false true = false ∧
    rule_art378_maleHeirEligible 61 false true = true := by
  decide

/-- Art. 383 CT: Interim wages or medical expenses paid by the employer never reduce the statutory indemnity. -/
theorem art383_interim_payments_never_deducted (indemnity interim : Cents) :
    rule_art383_netIndemnityCents indemnity interim = indemnity := rfl

/-- Art. 392 CT: Concurrent employment concentrates total multi-employer wage liability onto the accident-moment employer. -/
theorem art392_multi_employer_increases_base
    (accWage otherWage : Cents) (h : 0 < otherWage) :
    accWage < rule_art392_multiEmployerBaseCents accWage otherWage := by
  exact Nat.lt_add_of_pos_right h

end EcuadorLaborLaw.Corpus.TituloIV_Part1
