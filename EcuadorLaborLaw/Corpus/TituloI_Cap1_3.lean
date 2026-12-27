import EcuadorLaborLaw.Corpus.Schema

/-!
# Código del Trabajo — Título I, Caps. I–III: Contrato Individual, Capacidad y Efectos (Arts. 8–41)

Line-by-line formalization of all **40 articles** in *Título I, Capítulos I–III* of Ecuador's
*Código del Trabajo* (Codificación No. 2005-017, updated through Suplemento del Registro Oficial
No. 286, 18-V-2026):
- Capítulo I: De su naturaleza y especies (Arts. 8–34.4, incluyendo Art. (...) Del teletrabajo
  integrado en Art. 16 y los Arts. 24–30 derogados en 2015)
- Capítulo II: De la capacidad para contratar (Arts. 35–36)
- Capítulo III: De los efectos del contrato de trabajo (Arts. 37–41)

Pure law: zero exogenous economic models.
-/

namespace EcuadorLaborLaw.Corpus.TituloI_Cap1_3

/-- Art. 8.- Contrato individual. -/
def art8 : ArticleRecord := {
  id := "8"
  artNum := 8
  titulo := "Título I"
  heading := "Contrato individual"
  status := .vigente
  category := .definicion
  summary := "Convenio por el cual una persona se compromete con otra u otras a prestar servicios lícitos y personales, bajo dependencia, por una remuneración fijada por convenio, ley, contrato colectivo o costumbre."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 9.- Concepto de trabajador. -/
def art9 : ArticleRecord := {
  id := "9"
  artNum := 9
  titulo := "Título I"
  heading := "Concepto de trabajador"
  status := .vigente
  category := .definicion
  summary := "La persona que se obliga a la prestación del servicio o a la ejecución de la obra se denomina trabajador y puede ser empleado u obrero."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 10.- Concepto de empleador. -/
def art10 : ArticleRecord := {
  id := "10"
  artNum := 10
  titulo := "Título I"
  heading := "Concepto de empleador"
  status := .vigente
  category := .definicion
  summary := "Persona o entidad por cuya cuenta u orden se ejecuta la obra o presta el servicio; incluye al Estado, gobiernos seccionales, entidades públicas, ferrocarriles y bomberos respecto de sus obreros."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 11.- Clasificación (sustituido en 2015). -/
def art11 : ArticleRecord := {
  id := "11"
  artNum := 11
  titulo := "Título I"
  heading := "Clasificación"
  status := .reformado "Sustituido por Art. 1 Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .definicion
  summary := "Clasifica contratos: expreso/tácito; sueldo, jornal, participación o mixto; indefinido, temporada, eventual u ocasional; obra cierta, giro del negocio, tarea o destajo; individual, grupo o equipo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 12.- Contratos expreso y tácito. -/
def art12 : ArticleRecord := {
  id := "12"
  artNum := 12
  titulo := "Título I"
  heading := "Contratos expreso y tácito"
  status := .vigente
  category := .definicion
  summary := "Es expreso cuando las partes acuerdan condiciones de palabra o por escrito; a falta de estipulación expresa, se considera tácito toda relación de trabajo entre empleador y trabajador."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 13.- Formas de remuneración. -/
def art13 : ArticleRecord := {
  id := "13"
  artNum := 13
  titulo := "Título I"
  heading := "Formas de remuneración"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "A sueldo y jornal se pactan por unidad de tiempo; en participación da parte en utilidades del empleador; mixta combina sueldo o salario fijo con participación en el producto del negocio."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 14.- Contrato tipo y excepciones (sustituido en 2015). -/
def art14 : ArticleRecord := {
  id := "14"
  artNum := 14
  titulo := "Título I"
  heading := "Contrato tipo y excepciones"
  status := .reformado "Sustituido por Art. 2 Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .definicion
  summary := "Establece el contrato a tiempo indefinido como modalidad típica estable; exceptúa obra cierta no habitual, eventuales, ocasionales, temporada, aprendizaje y demás determinados por ley."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 15.- Período de prueba (sustituido en 2015). -/
def art15 : ArticleRecord := {
  id := "15"
  artNum := 15
  titulo := "Título I"
  heading := "Período de prueba"
  status := .reformado "Sustituido por Art. 3 Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .modalidadEspecial
  summary := "Prueba única en primer contrato indefinido: máx. 90 días (15 días en trabajo del hogar). Tope simultáneo del 15% de trabajadores (exención 6 meses por inicio o ampliación); exceso pasa a permanente."
  monetaryUnit := .none
  threshold := some {
    metric := "headcount_pct"
    cutoff := 15
    isHeadcountNotFTE := true
    description := "Máximo 15% simultáneo de trabajadores a prueba (90 días general, 15 días hogar; exención 6 meses)"
  }
  citesCT := []
}

/-- Art. 16.- Contratos por obra cierta, por tarea y a destajo; incluye Art. (...) Del teletrabajo (2020). -/
def art16 : ArticleRecord := {
  id := "16"
  artNum := 16
  titulo := "Título I"
  heading := "Contratos por obra cierta, por tarea, a destajo; y Art. (...) Del teletrabajo"
  status := .reformado "Disp. Ref. 1ra Ley s/n (R.O. 229-S, 22-VI-2020) agrega Art. (...) Del teletrabajo"
  category := .modalidadEspecial
  summary := "Define obra cierta, tarea y destajo; e incorpora el teletrabajo (autónomo, móvil, parcial, ocasional) con provisión de equipos, registro y derecho a desconexión mínima de 12 horas continuas en 24h."
  monetaryUnit := .none
  threshold := some {
    metric := "hours_disconnection"
    cutoff := 12
    isHeadcountNotFTE := false
    description := "Teletrabajo: derecho a desconexión mínimo de 12 horas continuas en período de 24 horas"
  }
  citesCT := []
}

/-- Art. 16.1.- Del contrato por obra o servicio determinado dentro del giro del negocio. -/
def art16_1 : ArticleRecord := {
  id := "16.1"
  artNum := 16
  titulo := "Título I"
  heading := "Del contrato por obra o servicio determinado dentro del giro del negocio"
  status := .reformado "Agregado por Art. 4 Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .modalidadEspecial
  summary := "Concluida la labor procede desahucio (Art. 185); obliga a recontratar en nuevas obras según plazas requeridas, configurándose despido intempestivo si no se llama existiendo vacante."
  monetaryUnit := .none
  threshold := none
  citesCT := ["185"]
}

/-- Art. 17.- Contratos eventuales, ocasionales, de temporada. -/
def art17 : ArticleRecord := {
  id := "17"
  artNum := 17
  titulo := "Título I"
  heading := "Contratos eventuales, ocasionales, de temporada"
  status := .reformado "Mandato Constituyente 8 Disp. Final 1ra (R.O. 330-S, 6-V-2008) y Ley s/n Disp. Ref. 5ta num. 3 (R.O. 351-S, 29-XII-2010)"
  category := .modalidadEspecial
  summary := "Eventuales: reemplazos o mayor demanda hasta 180 días en 365 (>2 períodos anuales → temporada); Ocasionales: máx. 30 días/año. Ambos con recargo del 35% hora del salario básico sectorial; temporada da estabilidad."
  monetaryUnit := .wageMultiple 3500
  threshold := some {
    metric := "days"
    cutoff := 180
    isHeadcountNotFTE := false
    description := "Eventuales máx. 180 días en 365 (>2 años → temporada); Ocasionales máx. 30 días/año; +35% recargo"
  }
  citesCT := []
}

/-- Art. 18.- Contrato escrito. -/
def art18 : ArticleRecord := {
  id := "18"
  artNum := 18
  titulo := "Título I"
  heading := "Contrato escrito"
  status := .vigente
  category := .obligacionEmpleador
  summary := "El contrato escrito puede celebrarse por instrumento público o privado; constará en un libro especial y se conferirá copia en cualquier tiempo a quien lo solicitare."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 19.- Contrato escrito obligatorio (sustituido en 2015). -/
def art19 : ArticleRecord := {
  id := "19"
  artNum := 19
  titulo := "Título I"
  heading := "Contrato escrito obligatorio"
  status := .reformado "Sustituido por Art. 5 Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .obligacionEmpleador
  summary := "Exige contrato escrito para trabajos técnicos/profesión, obra cierta >5 SBU de mano de obra, destajo/tarea >1 año, prueba, grupo/equipo, eventuales/ocasionales/temporada, aprendizaje y adolescentes ≥15 años."
  monetaryUnit := .sbuMultiple 50000
  threshold := some {
    metric := "sbu_multiple"
    cutoff := 5
    isHeadcountNotFTE := false
    description := "Contrato escrito obligatorio si obra cierta > 5 SBU; destajo/tarea > 1 año; adolescentes ≥ 15 años"
  }
  citesCT := []
}

/-- Art. 20.- Cruce de información. -/
def art20 : ArticleRecord := {
  id := "20"
  artNum := 20
  titulo := "Título I"
  heading := "Cruce de información"
  status := .reformado "Ley 2006-39 Art. 2 (R.O. 250, 13-IV-2006) y Ley s/n Art. 6 (R.O. 483-3S, 20-IV-2015)"
  category := .procedimientoAutoridad
  summary := "Ministerio cruza datos con IESS y ya no registra contratos escritos; sin contrato escrito, el adolescente prueba la relación por cualquier medio incluido juramento deferido, presumiéndose relación laboral."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 21.- Requisitos del contrato escrito. -/
def art21 : ArticleRecord := {
  id := "21"
  artNum := 21
  titulo := "Título I"
  heading := "Requisitos del contrato escrito"
  status := .vigente
  category := .obligacionEmpleador
  summary := "Debe consignar clase de trabajo, manera de ejecución, cuantía y forma de pago, duración, lugar de trabajo y declaración sobre sanciones y garantías; estos contratos están exentos de todo impuesto o tasa."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 22.- Condiciones del contrato tácito. -/
def art22 : ArticleRecord := {
  id := "22"
  artNum := 22
  titulo := "Título I"
  heading := "Condiciones del contrato tácito"
  status := .vigente
  category := .definicion
  summary := "En contratos tácitos rigen las condiciones de las leyes, pactos colectivos y usos y costumbres del lugar, aplicándose las mismas normas y efectos que a los expresos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 23.- Sujeción a los contratos colectivos. -/
def art23 : ArticleRecord := {
  id := "23"
  artNum := 23
  titulo := "Título I"
  heading := "Sujeción a los contratos colectivos"
  status := .vigente
  category := .colectivoHuelga
  summary := "De existir contratos colectivos, los contratos individuales no podrán realizarse sino en la forma y condiciones fijadas en aquellos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 23.1.- Regulación ministerial de relaciones especiales de trabajo. -/
def art23_1 : ArticleRecord := {
  id := "23.1"
  artNum := 23
  titulo := "Título I"
  heading := "Regulación ministerial de relaciones especiales de trabajo"
  status := .reformado "Agregado por Disp. Ref. 5ta num. 4 Ley s/n (R.O. 351-S, 29-XII-2010)"
  category := .procedimientoAutoridad
  summary := "El Ministerio del ramo podrá regular aquellas relaciones de trabajo especiales que no estén reguladas en el Código del Trabajo, de acuerdo con la Constitución."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 24.- Derogado (2015). -/
def art24 : ArticleRecord := {
  id := "24"
  artNum := 24
  titulo := "Título I"
  heading := "Derogado"
  status := .derogado "Derogado por Art. 8 Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .derogado
  summary := "Artículo derogado por la Ley Orgánica para la Justicia Laboral (2015), parte del régimen del contrato de enganche."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 25.- Derogado (2015). -/
def art25 : ArticleRecord := {
  id := "25"
  artNum := 25
  titulo := "Título I"
  heading := "Derogado"
  status := .derogado "Derogado por Art. 8 Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .derogado
  summary := "Artículo derogado por la Ley Orgánica para la Justicia Laboral (2015), parte del régimen del contrato de enganche."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 26.- Derogado (2015). -/
def art26 : ArticleRecord := {
  id := "26"
  artNum := 26
  titulo := "Título I"
  heading := "Derogado"
  status := .derogado "Derogado por Art. 8 Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .derogado
  summary := "Artículo derogado por la Ley Orgánica para la Justicia Laboral (2015), parte del régimen del contrato de enganche."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 27.- Derogado (2015). -/
def art27 : ArticleRecord := {
  id := "27"
  artNum := 27
  titulo := "Título I"
  heading := "Derogado"
  status := .derogado "Derogado por Art. 8 Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .derogado
  summary := "Artículo derogado por la Ley Orgánica para la Justicia Laboral (2015), parte del régimen del contrato de enganche."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 28.- Derogado (2015). -/
def art28 : ArticleRecord := {
  id := "28"
  artNum := 28
  titulo := "Título I"
  heading := "Derogado"
  status := .derogado "Derogado por Art. 8 Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .derogado
  summary := "Artículo derogado por la Ley Orgánica para la Justicia Laboral (2015), parte del régimen del contrato de enganche."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 29.- Derogado (2015). -/
def art29 : ArticleRecord := {
  id := "29"
  artNum := 29
  titulo := "Título I"
  heading := "Derogado"
  status := .derogado "Derogado por Art. 8 Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .derogado
  summary := "Artículo derogado por la Ley Orgánica para la Justicia Laboral (2015), parte del régimen del contrato de enganche."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 30.- Derogado (2015). -/
def art30 : ArticleRecord := {
  id := "30"
  artNum := 30
  titulo := "Título I"
  heading := "Derogado"
  status := .derogado "Derogado por Art. 8 Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .derogado
  summary := "Artículo derogado por la Ley Orgánica para la Justicia Laboral (2015), parte del régimen del contrato de enganche."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 31.- Trabajo de grupo. -/
def art31 : ArticleRecord := {
  id := "31"
  artNum := 31
  titulo := "Título I"
  heading := "Trabajo de grupo"
  status := .vigente
  category := .modalidadEspecial
  summary := "El empleador conserva derechos y deberes individuales frente a cada miembro del grupo; con remuneración única se reparte según pacto o participación, y quien se separa cobra parte proporcional."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 32.- Contrato de equipo (reformado en 2015). -/
def art32 : ArticleRecord := {
  id := "32"
  artNum := 32
  titulo := "Título I"
  heading := "Contrato de equipo"
  status := .reformado "Reformado por Art. 14 Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .modalidadEspecial
  summary := "El empleador contrata con el equipo en bloque; despedir a uno o más integrantes se considera despido de todo el grupo con indemnizaciones para todos, salvo sustitución por faltas graves o riesgos de trabajo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 33.- Jefe de equipo. -/
def art33 : ArticleRecord := {
  id := "33"
  artNum := 33
  titulo := "Título I"
  heading := "Jefe de equipo"
  status := .vigente
  category := .modalidadEspecial
  summary := "El jefe elegido o reconocido por el equipo representa a sus integrantes como gestor de negocios, pero requiere autorización especial para cobrar y repartir la remuneración común."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 34.- Sustitución de trabajador. -/
def art34 : ArticleRecord := {
  id := "34"
  artNum := 34
  titulo := "Título I"
  heading := "Sustitución de trabajador"
  status := .vigente
  category := .modalidadEspecial
  summary := "Si un trabajador deja de pertenecer al equipo puede ser sustituido previa aceptación del empleador; los auxiliares o ayudantes puestos por el empleador no se consideran miembros del equipo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 34.1.- Trabajo Juvenil (sustituido en 2023). -/
def art34_1 : ArticleRecord := {
  id := "34.1"
  artNum := 34
  titulo := "Título I"
  heading := "Trabajo Juvenil"
  status := .reformado "Agregado por Art. 3 Ley s/n (R.O. 720-S, 28-III-2016); sustituido por Disp. Ref. 1ra num. 1 Ley s/n (R.O. 222-S, 4-I-2023)"
  category := .modalidadEspecial
  summary := "Vincula laboralmente a jóvenes entre 18 y 29 años para primer empleo y promoción de habilidades; el Ministerio del Trabajo regula el número o porcentaje mínimo por tamaño y actividad empresarial."
  monetaryUnit := .none
  threshold := some {
    metric := "age"
    cutoff := 18
    isHeadcountNotFTE := false
    description := "Trabajo juvenil aplicable a personas entre 18 y 29 años de edad inclusive"
  }
  citesCT := []
}

/-- Art. 34.2.- Condiciones del trabajo Juvenil. -/
def art34_2 : ArticleRecord := {
  id := "34.2"
  artNum := 34
  titulo := "Título I"
  heading := "Condiciones del trabajo Juvenil"
  status := .reformado "Agregado por Art. 3 Ley s/n (R.O. 720-S, 28-III-2016)"
  category := .modalidadEspecial
  summary := "La contratación juvenil no puede sustituir trabajadores con relación estable y directa, debiendo implicar siempre incremento del número total de trabajadores estables del empleador."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 34.3.- Aporte a la Seguridad Social (Trabajo Juvenil). -/
def art34_3 : ArticleRecord := {
  id := "34.3"
  artNum := 34
  titulo := "Título I"
  heading := "Aporte a la Seguridad Social"
  status := .reformado "Agregado por Art. 3 Ley s/n (R.O. 720-S, 28-III-2016)"
  category := .modalidadEspecial
  summary := "Estado cubre aporte patronal hasta 2 SBU por 1 año si contratos juveniles ≤20% de nómina estable; por exceso salarial o sobre el 20% paga el empleador, regulándose la deducibilidad de Impuesto a la Renta."
  monetaryUnit := .sbuMultiple 20000
  threshold := some {
    metric := "headcount_pct"
    cutoff := 20
    isHeadcountNotFTE := true
    description := "Subsidio estatal del aporte patronal hasta 2 SBU/año si contratos juveniles ≤ 20% de nómina estable"
  }
  citesCT := []
}

/-- Art. 34.4.- Verificación y Control (Trabajo Juvenil). -/
def art34_4 : ArticleRecord := {
  id := "34.4"
  artNum := 34
  titulo := "Título I"
  heading := "Verificación y Control"
  status := .reformado "Agregado por Art. 3 Ley s/n (R.O. 720-S, 28-III-2016)"
  category := .modalidadEspecial
  summary := "Contratos juveniles deben ser escritos (Art. 19) y cumplir registro del Art. 42 num. 7; la cobertura estatal del aporte patronal exige que el trabajador alcance estabilidad de al menos 12 meses."
  monetaryUnit := .none
  threshold := some {
    metric := "months"
    cutoff := 12
    isHeadcountNotFTE := false
    description := "Obligación estatal del aporte patronal juvenil requiere estabilidad mínima de 12 meses"
  }
  citesCT := ["19", "42"]
}

/-- Art. 35.- Quienes pueden contratar (sustituido en 2006). -/
def art35 : ArticleRecord := {
  id := "35"
  artNum := 35
  titulo := "Título I"
  heading := "Quienes pueden contratar"
  status := .reformado "Sustituido por Art. 3 Ley 2006-39 (R.O. 250, 13-IV-2006)"
  category := .derechoBeneficio
  summary := "Son hábiles quienes tienen capacidad civil; además, adolescentes que han cumplido 15 años tienen capacidad legal para suscribir contratos de trabajo sin autorización y cobrar directamente su remuneración."
  monetaryUnit := .none
  threshold := some {
    metric := "age"
    cutoff := 15
    isHeadcountNotFTE := false
    description := "Adolescentes desde 15 años tienen capacidad legal plena para contratar y cobrar remuneración"
  }
  citesCT := []
}

/-- Art. 36.- Representantes de los empleadores (reformado por COMF 2014). -/
def art36 : ArticleRecord := {
  id := "36"
  artNum := 36
  titulo := "Título I"
  heading := "Representantes de los empleadores"
  status := .reformado "Reformado por Disp. Ref. 6ta COMF (R.O. 332-2S, 12-IX-2014)"
  category := .obligacionEmpleador
  summary := "Directores, gerentes, administradores y quienes ejercen dirección son representantes y solidariamente responsables con el empleador, salvo entidades del sector público y empresas públicas (inmunidad de administradores)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 37.- Regulación de los contratos. -/
def art37 : ArticleRecord := {
  id := "37"
  artNum := 37
  titulo := "Título I"
  heading := "Regulación de los contratos"
  status := .vigente
  category := .principio
  summary := "Los contratos de trabajo están regulados por las disposiciones del Código del Trabajo, aun a falta de referencia expresa y a pesar de lo que se pacte en contrario."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 38.- Riesgos provenientes del trabajo. -/
def art38 : ArticleRecord := {
  id := "38"
  artNum := 38
  titulo := "Título I"
  heading := "Riesgos provenientes del trabajo"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Los riesgos provenientes del trabajo son de cargo del empleador, quien debe indemnizar el daño personal conforme al Código del Trabajo siempre que el beneficio no sea concedido por el IESS."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 39.- Divergencias entre las partes. -/
def art39 : ArticleRecord := {
  id := "39"
  artNum := 39
  titulo := "Título I"
  heading := "Divergencias entre las partes"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Las divergencias sobre remuneración o clase de trabajo se resuelven por lo percibido y servicios prestados durante el último mes; en subsidio, por la costumbre de la localidad."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 40.- Derechos exclusivos del trabajador. -/
def art40 : ArticleRecord := {
  id := "40"
  artNum := 40
  titulo := "Título I"
  heading := "Derechos exclusivos del trabajador"
  status := .vigente
  category := .derechoBeneficio
  summary := "El empleador no puede exigir obligaciones de un contrato que debió ser escrito y no lo fue, ni alegar nulidad contractual; sólo el trabajador puede hacer valer tales derechos o invocar nulidad."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 41.- Responsabilidad solidaria de empleadores (reformado por Mandato 8). -/
def art41 : ArticleRecord := {
  id := "41"
  artNum := 41
  titulo := "Título I"
  heading := "Responsabilidad solidaria de empleadores"
  status := .reformado "Reformado por Disp. Final 1ra Mandato Constituyente 8 (R.O. 330-S, 6-V-2008)"
  category := .obligacionEmpleador
  summary := "Cuando el trabajo se realice para dos o más empleadores interesados en la misma empresa como condueños, socios o copartícipes, todos serán solidariamente responsables de toda obligación laboral."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-! ## Executable Legal Rules (Arts. 15, 16, 16.1, 17, 19, 20, 32, 34.1–34.4, 35, 36, 39, 40) -/

/-- Art. 15 CT: Maximum trial period in days (15 for domestic work, 90 otherwise). -/
def rule_art15_maxTrialDays (isDomestic : Bool) : Nat :=
  if isDomestic then 15 else 90

/-- Art. 15 CT: A trial period is legally valid only on a first indefinite contract,
    with no prior trial between the same parties, and within the statutory day limit. -/
def rule_art15_trialValid
    (isFirstIndefiniteContract isDomestic hasPriorTrialBetweenParties : Bool)
    (days : Nat) : Bool :=
  isFirstIndefiniteContract && !hasPriorTrialBetweenParties &&
  days ≤ rule_art15_maxTrialDays isDomestic

/-- Art. 15 CT: Employer may not exceed 15% of total headcount simultaneously on trial
    (exempt for 6 months after startup, expansion, or diversification). -/
def rule_art15_headcountCapExceeded
    (trialWorkers totalWorkers : Nat) (withinSixMonthExemption : Bool) : Bool :=
  !withinSixMonthExemption && (trialWorkers * 100 > 15 * totalWorkers)

/-- Art. 16 (Teletrabajo) CT: At least 12 continuous disconnection hours per 24h and no contact on rest/leave. -/
def rule_art16_teleworkDisconnectionValid
    (continuousRestHours : Nat) (contactedOnRestOrLeave : Bool) : Bool :=
  12 ≤ continuousRestHours && !contactedOnRestOrLeave

/-- Art. 16.1 CT: Failure to recall a prior obra-dentro-del-giro worker when needed and slots exist
    constitutes *despido intempestivo*. -/
def rule_art16_1_unjustifiedFailureToRecall
    (workerCalled operationallyNeeded openSlotsExist : Bool) : Bool :=
  !workerCalled && operationallyNeeded && openSlotsExist

/-- Art. 16.1 CT: Rehire obligation terminates if the worker fails to attend when called. -/
def rule_art16_1_obligationExtinguished (workerCalled workerAttended : Bool) : Bool :=
  workerCalled && !workerAttended

/-- Art. 17 CT: Eventual contract for demand surges is capped at 180 days within 365 days. -/
def rule_art17_eventualWithinLimit (daysIn365 : Nat) : Bool :=
  daysIn365 ≤ 180

/-- Art. 17 CT: Eventual demand repeating for more than 2 annual periods converts into a seasonal contract. -/
def rule_art17_convertsToSeasonal (annualPeriodsRepeated : Nat) : Bool :=
  2 < annualPeriodsRepeated

/-- Art. 17 CT: Occasional contract is capped at 30 days in a year. -/
def rule_art17_occasionalWithinLimit (daysInYear : Nat) : Bool :=
  daysInYear ≤ 30

/-- Art. 17 CT: Eventual and occasional contracts carry a +35% surcharge on sectoral basic hourly wage. -/
def rule_art17_hourlyWageWithSurcharge (sectoralBasicHourlyCents : Cents) : Cents :=
  sectoralBasicHourlyCents + applyBps sectoralBasicHourlyCents 3500

/-- Art. 19 CT: Mandatory written contract check covering quantitative thresholds (>5 SBU, >1 year, ≥15 age). -/
def rule_art19_writtenContractRequired
    (isTechnicalOrArt isObraCierta isPieceOrTask isTrial isGroupOrTeam
     isEventualOccasionalSeasonal isApprentice isAdolescent : Bool)
    (obraCiertaLaborCents sbuCents : Cents)
    (pieceOrTaskMonths : Nat) : Bool :=
  isTechnicalOrArt ||
  (isObraCierta && obraCiertaLaborCents > 5 * sbuCents) ||
  (isPieceOrTask && 12 < pieceOrTaskMonths) ||
  isTrial || isGroupOrTeam || isEventualOccasionalSeasonal ||
  isApprentice || isAdolescent

/-- Art. 20 CT: Benefiting from an adolescent's work creates a statutory presumption of labor relationship. -/
def rule_art20_adolescentPresumedLabor (benefitedFromAdolescentWork : Bool) : Bool :=
  benefitedFromAdolescentWork

/-- Art. 32 CT: Dismissing ≥ 1 member of a team contract counts as dismissing the entire team. -/
def rule_art32_teamDismissalHeadcount (dismissedMembers totalTeamMembers : Nat) : Nat :=
  if 0 < dismissedMembers then totalTeamMembers else 0

/-- Art. 34.1 CT: Youth labor contract eligibility (ages 18 to 29 inclusive). -/
def rule_art34_1_youthEligible (age : Nat) : Bool :=
  18 ≤ age && age ≤ 29

/-- Art. 34.2 CT: Youth hiring must strictly increase total stable workforce (no substitution). -/
def rule_art34_2_netStableIncrease (priorStableHeadcount newStableHeadcount : Nat) : Bool :=
  priorStableHeadcount < newStableHeadcount

/-- Art. 34.3 CT: Maximum number of youth contracts eligible for State IESS subsidy (20% of stable payroll). -/
def rule_art34_3_subsidizedHeadcountCap (stablePayroll : Nat) : Nat :=
  (20 * stablePayroll) / 100

/-- Art. 34.3 CT: Employer IESS contribution payable per youth worker (cents) given wage, SBU,
    employer IESS rate (`employerRateBps`, e.g. 1115 for 11.15%), and whether worker falls within the 20% cap. -/
def rule_art34_3_employerContributionCents
    (workerWageCents sbuCents : Cents)
    (employerRateBps : Bps)
    (within20PctCap : Bool) : Cents :=
  if !within20PctCap then
    applyBps workerWageCents employerRateBps
  else if workerWageCents ≤ 2 * sbuCents then
    0
  else
    applyBps (workerWageCents - 2 * sbuCents) employerRateBps

/-- Art. 34.4 CT: State obligation to cover youth employer contribution requires ≥ 12 months stability. -/
def rule_art34_4_stateSubsidyStabilityMet (stabilityMonths : Nat) : Bool :=
  12 ≤ stabilityMonths

/-- Art. 35 CT: Adolescents aged 15+ may legally sign labor contracts without authorization. -/
def rule_art35_adolescentCapacity (age : Nat) : Bool :=
  15 ≤ age

/-- Art. 36 CT: Employer representatives are solidarily liable except in public-sector entities/enterprises. -/
def rule_art36_representativeSolidaryLiability (isPublicSectorOrEnterprise : Bool) : Bool :=
  !isPublicSectorOrEnterprise

/-- Art. 39 CT: Enumeration of statutory tie-breakers for wage/work disputes. -/
inductive DisputeTieBreaker where
  | lastMonthObserved
  | localCustom
  deriving DecidableEq, Repr

/-- Art. 39 CT: Use last month's wage/work first; fall back to local custom only if insufficient. -/
def rule_art39_resolveDispute (lastMonthDeterminable : Bool) : DisputeTieBreaker :=
  if lastMonthDeterminable then .lastMonthObserved else .localCustom

/-- Art. 40 CT: Employer cannot enforce obligations from an unwritten contract when writing was mandatory. -/
def rule_art40_employerCanEnforce (writtenRequired wasWritten : Bool) : Bool :=
  !writtenRequired || wasWritten

/-- Art. 40 CT: Only the worker may invoke any ground of contract nullity. -/
def rule_art40_mayInvokeNullity (isWorker : Bool) : Bool :=
  isWorker

/-- Complete ordered list of all 40 articles in Título I, Capítulos I–III (Arts. 8–41). -/
def articles : List ArticleRecord :=
  [ art8, art9, art10, art11, art12, art13, art14, art15, art16, art16_1
  , art17, art18, art19, art20, art21, art22, art23, art23_1, art24, art25
  , art26, art27, art28, art29, art30, art31, art32, art33, art34, art34_1
  , art34_2, art34_3, art34_4, art35, art36, art37, art38, art39, art40, art41 ]

/-! ## Verified Theorems -/

theorem count_exact : articles.length = 40 := by decide

theorem unique_ids : hasUniqueIds articles = true := by decide

theorem active_and_derogated_counts :
    (activeArticles articles).length = 33 ∧
    (derogatedArticles articles).length = 7 := by decide

theorem headcount_cliffs_identified :
    (headcountCliffArticles articles).map (·.id) = ["15", "34.3"] := by decide

theorem sbu_indexed_clauses_identified :
    (sbuIndexedArticles articles).map (·.id) = ["19", "34.3"] := by decide

theorem art15_domestic_trial_strictly_shorter :
    rule_art15_maxTrialDays true < rule_art15_maxTrialDays false := by decide

theorem art15_headcount_cliff_at_15_pct :
    rule_art15_headcountCapExceeded 3 20 false = false ∧
    rule_art15_headcountCapExceeded 4 20 false = true := by decide

theorem art17_eventual_repeat_triggers_seasonal_conversion :
    rule_art17_convertsToSeasonal 2 = false ∧
    rule_art17_convertsToSeasonal 3 = true := by decide

theorem art32_single_dismissal_triggers_whole_team_indemnity (n : Nat) :
    rule_art32_teamDismissalHeadcount 1 n = n := by
  simp [rule_art32_teamDismissalHeadcount]

/-- Art. 34.3 CT 20% headcount cliff: for a 2-SBU youth worker ($96,400 cents at $482 SBU, 11.15% IESS),
    the worker inside the 20% cap costs the employer $0 in IESS contribution, while the marginal worker
    crossing the 20% cap costs the employer the entire $107.486 -> 10748 cents contribution. -/
theorem art34_3_twenty_percent_headcount_cliff :
    rule_art34_3_employerContributionCents 96400 48200 1115 true = 0 ∧
    rule_art34_3_employerContributionCents 96400 48200 1115 false = 10748 := by decide

theorem art36_public_sector_rep_shielded_unlike_private :
    rule_art36_representativeSolidaryLiability false = true ∧
    rule_art36_representativeSolidaryLiability true = false := by decide

theorem art40_asymmetric_nullity_and_unwritten_enforcement :
    rule_art40_employerCanEnforce true false = false ∧
    rule_art40_mayInvokeNullity true = true ∧
    rule_art40_mayInvokeNullity false = false := by decide

end EcuadorLaborLaw.Corpus.TituloI_Cap1_3
