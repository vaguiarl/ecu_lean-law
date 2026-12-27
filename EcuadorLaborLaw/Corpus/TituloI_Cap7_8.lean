import EcuadorLaborLaw.Corpus.Schema

/-!
# Código del Trabajo — Título I, Caps. VII–VIII: Salarios Mínimos, Trabajo de Mujeres y Menores y Aprendices (Arts. 117–168)

Line-by-line formalization of all 58 articles in `TituloI_Cap7_8` of Ecuador's *Código del Trabajo*
(Codificación No. 2005-017, updated through Suplemento del Registro Oficial No. 286, 18-V-2026).
Pure law: zero exogenous economic models.
-/

namespace EcuadorLaborLaw.Corpus.TituloI_Cap7_8

/-- Art. 117.- Remuneración Unificada. -/
def art117 : ArticleRecord := {
  id := "117"
  artNum := 117
  titulo := "Título I"
  heading := "Remuneración Unificada"
  status := .reformado "Ley s/n Art. 13 (R.O. 483-3S, 20-IV-2015): CNTS y SBU privado"
  category := .remuneracionUtilidades
  summary := "Define la remuneración unificada desde 2000; el Estado vía CNTS fija anualmente el SBU y comisiones sectoriales revisan salarios mínimos exclusivamente del sector privado."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 118.- Consejo Nacional de Trabajo y Salarios. -/
def art118 : ArticleRecord := {
  id := "118"
  artNum := 118
  titulo := "Título I"
  heading := "Consejo Nacional de Trabajo y Salarios"
  status := .reformado "Sustituido por Ley s/n Art. 11 (R.O. 483-3S, 20-IV-2015)"
  category := .procedimientoAutoridad
  summary := "Órgano tripartito consultivo del Ministerio de Trabajo; sin consenso en 5 días hábiles el Ministro fija el incremento según el IPC proyectado; también fija escalas del sector público."
  monetaryUnit := .none
  threshold := some {
    metric := "business_days"
    cutoff := 5
    isHeadcountNotFTE := false
    description := "Hasta 5 días hábiles para nueva reunión del CNTS antes de fijación ministerial por IPC proyectado."
  }
  citesCT := []
}

/-- Art. 119.- Atribuciones del Consejo Nacional del Trabajo y Salarios. -/
def art119 : ArticleRecord := {
  id := "119"
  artNum := 119
  titulo := "Título I"
  heading := "Atribuciones del Consejo Nacional del Trabajo y Salarios"
  status := .reformado "Sustituido por Ley s/n Art. 12 (R.O. 483-3S, 20-IV-2015)"
  category := .procedimientoAutoridad
  summary := "Corresponde al CNTS desarrollar el diálogo social sobre políticas de trabajo y remuneraciones y asesorar al Ministro rector del trabajo en materia salarial."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 120.- Reglamento del Consejo Nacional de Trabajo y Salarios. -/
def art120 : ArticleRecord := {
  id := "120"
  artNum := 120
  titulo := "Título I"
  heading := "Reglamento del Consejo Nacional de Trabajo y Salarios"
  status := .reformado "Ley s/n Art. 13 (R.O. 483-3S, 20-IV-2015)"
  category := .procedimientoAutoridad
  summary := "El Ministro de Trabajo y Empleo dictará el reglamento para el funcionamiento del Consejo Nacional de Trabajo y Salarios."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 121.- Obligaciones de los empleadores (información al CNTS). -/
def art121 : ArticleRecord := {
  id := "121"
  artNum := 121
  titulo := "Título I"
  heading := "Obligaciones de los empleadores"
  status := .reformado "Ley s/n Art. 13 (R.O. 483-3S, 20-IV-2015)"
  category := .obligacionEmpleador
  summary := "Las entidades públicas o semipúblicas, empresas y empleadores están obligados a proporcionar al CNTS la información requerida para el cumplimiento de sus funciones."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 122.- Comisiones Sectoriales. -/
def art122 : ArticleRecord := {
  id := "122"
  artNum := 122
  titulo := "Título I"
  heading := "Comisiones Sectoriales"
  status := .reformado "Ley s/n Art. 13 (R.O. 483-3S, 20-IV-2015)"
  category := .procedimientoAutoridad
  summary := "Comisiones sectoriales tripartitas (vocal ministerial presidente, empleadores y trabajadores) proponen al CNTS fijación y revisión de salarios sectoriales privados."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 123.- Convocatoria a las Comisiones Sectoriales. -/
def art123 : ArticleRecord := {
  id := "123"
  artNum := 123
  titulo := "Título I"
  heading := "Convocatoria a las Comisiones Sectoriales"
  status := .reformado "Ley s/n Art. 13 (R.O. 483-3S, 20-IV-2015)"
  category := .procedimientoAutoridad
  summary := "El CNTS convoca comisiones sectoriales según Art. 122; tras 3 meses remiten informe técnico al CNTS para análisis y envío al Ministro (conserva mención residual a CONADES)."
  monetaryUnit := .none
  threshold := some {
    metric := "months"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "Plazo de 3 meses tras la convocatoria para estudio técnico de las comisiones sectoriales."
  }
  citesCT := ["122"]
}

/-- Art. 124.- Acuerdo de aprobación. -/
def art124 : ArticleRecord := {
  id := "124"
  artNum := 124
  titulo := "Título I"
  heading := "Acuerdo de aprobación"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Las fijaciones de sueldos y salarios establecidas conforme a este parágrafo se aprueban mediante acuerdo ministerial (nota: reforma de 2015 no halló texto a sustituir)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 125.- Representantes en el CNTS y en las comisiones sectoriales. -/
def art125 : ArticleRecord := {
  id := "125"
  artNum := 125
  titulo := "Título I"
  heading := "Representantes en el Consejo Nacional de Trabajo y Salarios y en las comisiones sectoriales"
  status := .reformado "Ley s/n Art. 13 (R.O. 483-3S, 20-IV-2015)"
  category := .procedimientoAutoridad
  summary := "Los representantes de trabajadores y empleadores en el CNTS y en las comisiones sectoriales de cada rama de actividad tendrán su respectivo suplente."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 126.- Consideraciones para las fijaciones de sueldos, salarios y remuneraciones básicas mínimas unificadas. -/
def art126 : ArticleRecord := {
  id := "126"
  artNum := 126
  titulo := "Título I"
  heading := "Consideraciones para las fijaciones de sueldos, salarios y remuneraciones básicas mínimas unificadas"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "Criterios de fijación salarial: necesidades del trabajador jefe de familia y circunscripción, desgaste biosíquico por rama, rendimiento efectivo y sugerencias de partes."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 127.- Recurso de apelación. -/
def art127 : ArticleRecord := {
  id := "127"
  artNum := 127
  titulo := "Título I"
  heading := "Recurso de apelación"
  status := .reformado "Ley s/n Art. 13 (R.O. 483-3S, 20-IV-2015)"
  category := .procedimientoAutoridad
  summary := "Si una resolución de comisión sectorial no es unánime, los miembros inconformes pueden apelar en el término de 3 días ante el CNTS."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "Término de 3 días para apelar resoluciones no unánimes de comisiones sectoriales ante el CNTS."
  }
  citesCT := []
}

/-- Art. 128.- Atribuciones de la Unidad Técnica Salarial. -/
def art128 : ArticleRecord := {
  id := "128"
  artNum := 128
  titulo := "Título I"
  heading := "Atribuciones de la Unidad Técnica Salarial"
  status := .vigente
  category := .sancionMulta
  summary := "UTS recopila datos y exige contabilidad; si el empleador incumple, el Subsecretario impone multa del 25% al 100% del SMVG ($1 a $4 USD); coordina publicación en R.O."
  monetaryUnit := .smvgLegacy 100
  threshold := none
  citesCT := []
}

/-- Art. 129.- Comisiones de trabajo. -/
def art129 : ArticleRecord := {
  id := "129"
  artNum := 129
  titulo := "Título I"
  heading := "Comisiones de trabajo"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Además de las comisiones sectoriales, se conformarán y actuarán las comisiones de trabajo en los casos señalados conforme a las normas legales y reglamentarias."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 130.- Prohibición de indexación. -/
def art130 : ArticleRecord := {
  id := "130"
  artNum := 130
  titulo := "Título I"
  heading := "Prohibición de indexación"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "Prohíbese usar el sueldo o remuneración básica mínima unificada o el salario sectorial unificado para cuantificar o reajustar ingresos laborales; toda indexación es nula."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 131.- Unificación salarial. -/
def art131 : ArticleRecord := {
  id := "131"
  artNum := 131
  titulo := "Título I"
  heading := "Unificación salarial"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "Desde 13-III-2000 unifica 15.º y 16.º sueldos e incorpora USD 40 mensuales (bonificación + compensación) a razón de USD 8/año de 2001 a 2005; incrementos imputables al CONADES."
  monetaryUnit := .usdFixed 4000
  threshold := some {
    metric := "year"
    cutoff := 2005
    isHeadcountNotFTE := false
    description := "Incorporación gradual de USD 40 ($8/año desde 2001) culminada el 1 de enero de 2005."
  }
  citesCT := []
}

/-- Art. 132.- Congelamiento del valor de la compensación por el incremento del costo de vida y de la bonificación complementaria. -/
def art132 : ArticleRecord := {
  id := "132"
  artNum := 132
  titulo := "Título I"
  heading := "Congelamiento del valor de la compensación por el incremento del costo de vida y de la bonificación complementaria"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "Congela al 1-I-2000 la compensación por costo de vida en USD 12 y la bonificación complementaria en USD 28 (USD 40 total); prohíbe su revisión y todo sueldo adicional."
  monetaryUnit := .usdFixed 4000
  threshold := none
  citesCT := []
}

/-- Art. 133.- Salario mínimo vital general. -/
def art133 : ArticleRecord := {
  id := "133"
  artNum := 133
  titulo := "Título I"
  heading := "Salario mínimo vital general"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "Mantiene exclusivamente con fines referenciales el SMVG de USD 4.00 para sueldos indexados, sanciones o multas, impuestos, tasas y cálculo de jubilación patronal."
  monetaryUnit := .usdFixed 400
  threshold := none
  citesCT := []
}

/-- Art. 133.1.- Límites a Brechas Remunerativas. -/
def art133_1 : ArticleRecord := {
  id := "133.1"
  artNum := 133
  titulo := "Título I"
  heading := "Límites a Brechas Remunerativas"
  status := .reformado "Agregado por Ley s/n Art. 23 (R.O. 483-3S, 20-IV-2015)"
  category := .remuneracionUtilidades
  summary := "Ministerio de Trabajo puede fijar brecha máxima entre altos directivos y el salario más bajo de la empresa mediante multiplicador anual; el exceso no es deducible de IR."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 134.- Prohibición del trabajo de niños, niñas y adolescentes. -/
def art134 : ArticleRecord := {
  id := "134"
  artNum := 134
  titulo := "Título I"
  heading := "Prohibición del trabajo de niños, niñas y adolescentes"
  status := .reformado "Sustituido por Ley 2006-39 Art. 4 (R.O. 250, 13-IV-2006)"
  category := .prohibicionEmpleador
  summary := "Prohíbe todo trabajo por cuenta ajena a menores de 15 años; quien viole paga doble remuneración, todas las obligaciones sociales, multa máx. Art. 95 CNA y clausura por reincidencia."
  monetaryUnit := .wageMultiple 20000
  threshold := some {
    metric := "age_years"
    cutoff := 15
    isHeadcountNotFTE := false
    description := "Edad mínima general de admisión al empleo: 15 años."
  }
  citesCT := []
}

/-- Art. 135.- Horas para concurrencia a la escuela. -/
def art135 : ArticleRecord := {
  id := "135"
  artNum := 135
  titulo := "Título I"
  heading := "Horas para concurrencia a la escuela"
  status := .reformado "Reformado por Ley 2006-39 Art. 5 (R.O. 250, 13-IV-2006)"
  category := .obligacionEmpleador
  summary := "Empleadores de mayores de 15 y menores de 18 años sin instrucción básica deben dar 2 horas diarias libres para escuela; obstaculizar acarrea multa máx. Art. 95 CNA."
  monetaryUnit := .none
  threshold := some {
    metric := "hours_day"
    cutoff := 2
    isHeadcountNotFTE := false
    description := "2 horas diarias libres obligatorias para instrucción básica de trabajadores de 15 a 17 años."
  }
  citesCT := []
}

/-- Art. 136.- Límite de la jornada de trabajo y remuneración de los adolescentes. -/
def art136 : ArticleRecord := {
  id := "136"
  artNum := 136
  titulo := "Título I"
  heading := "Límite de la jornada de trabajo y remuneración de los adolescentes"
  status := .reformado "Sustituido por Ley 2006-39 Art. 6 (R.O. 250, 13-IV-2006)"
  category := .jornadaDescanso
  summary := "Jornada máxima de adolescentes desde 15 años: 6 horas diarias y 30 semanales sin afectar educación; para remuneración remite al Art. 119 CT (desfasado tras reforma 2015)."
  monetaryUnit := .none
  threshold := some {
    metric := "hours_week"
    cutoff := 30
    isHeadcountNotFTE := false
    description := "Tope de 6 horas diarias y 30 horas semanales para trabajadores adolescentes desde 15 años."
  }
  citesCT := ["119"]
}

/-- Art. 137.- Prohibición de trabajo nocturno para menores. -/
def art137 : ArticleRecord := {
  id := "137"
  artNum := 137
  titulo := "Título I"
  heading := "Prohibición de trabajo nocturno para menores"
  status := .vigente
  category := .prohibicionEmpleador
  summary := "Prohíbese absolutamente el trabajo nocturno de menores de dieciocho años de edad."
  monetaryUnit := .none
  threshold := some {
    metric := "age_years"
    cutoff := 18
    isHeadcountNotFTE := false
    description := "Prohibición de trabajo nocturno para menores de 18 años."
  }
  citesCT := []
}

/-- Art. 138.- Trabajos prohibidos a menores. -/
def art138 : ArticleRecord := {
  id := "138"
  artNum := 138
  titulo := "Título I"
  heading := "Trabajos prohibidos a menores"
  status := .reformado "Sustituido por Ley 2006-39 Art. 7 (R.O. 250, 13-IV-2006)"
  category := .prohibicionEmpleador
  summary := "Prohíbe ocupar a menores de 18 años en labores peligrosas o insalubres, esclavitud, explotación sexual, ilícitos, minería, alcohol, explosivos, guardianía y Art. 87 CNA."
  monetaryUnit := .none
  threshold := some {
    metric := "age_years"
    cutoff := 18
    isHeadcountNotFTE := false
    description := "Prohibición de industrias y tareas peligrosas o insalubres a menores de 18 años."
  }
  citesCT := []
}

/-- Art. 139.- Límites máximos de carga para mujeres y menores. -/
def art139 : ArticleRecord := {
  id := "139"
  artNum := 139
  titulo := "Título I"
  heading := "Límites máximos de carga para mujeres y menores"
  status := .reformado "Reformado por Ley 2006-39 Art. 8 (R.O. 250, 13-IV-2006)"
  category := .riesgosTrabajo
  summary := "Límites de carga manual: varones 15-18 años 25 lb; mujeres 15-18 años 20 lb; mujeres 21+ años 25 lb (deja vacío normativo para mujeres de 19 y 20 años)."
  monetaryUnit := .none
  threshold := some {
    metric := "pounds_load"
    cutoff := 25
    isHeadcountNotFTE := false
    description := "Topes manuales: 25 lb (varones 15-18 y mujeres >=21) y 20 lb (mujeres 15-18)."
  }
  citesCT := []
}

/-- Art. 140.- Trabajos subterráneos. -/
def art140 : ArticleRecord := {
  id := "140"
  artNum := 140
  titulo := "Título I"
  heading := "Trabajos subterráneos"
  status := .vigente
  category := .definicion
  summary := "Define los trabajos subterráneos del Art. 138 num. 4 lit. f como toda excavación bajo superficie en minas o canteras públicas o privadas con empleo de personas."
  monetaryUnit := .none
  threshold := none
  citesCT := ["138"]
}

/-- Art. 141.- Examen médico de aptitud. -/
def art141 : ArticleRecord := {
  id := "141"
  artNum := 141
  titulo := "Título I"
  heading := "Examen médico de aptitud"
  status := .reformado "Reformado por Ley 2006-39 Art. 9 (R.O. 250, 13-IV-2006)"
  category := .riesgosTrabajo
  summary := "Empresas con trabajadores mayores de 18 y menores de 21 años en minas o canteras subterráneas deben exigir examen médico previo con radiografía pulmonar y exámenes periódicos."
  monetaryUnit := .none
  threshold := some {
    metric := "age_years"
    cutoff := 21
    isHeadcountNotFTE := false
    description := "Rango de edad >18 y <21 años sujeto a examen médico previo en trabajos subterráneos."
  }
  citesCT := []
}

/-- Art. 142.- Periodicidad de los exámenes médicos. -/
def art142 : ArticleRecord := {
  id := "142"
  artNum := 142
  titulo := "Título I"
  heading := "Periodicidad de los exámenes médicos"
  status := .vigente
  category := .riesgosTrabajo
  summary := "La periodicidad de los reconocimientos médicos de aptitud en trabajos subterráneos será anual, salvo que reglamentariamente se fije un plazo menor."
  monetaryUnit := .none
  threshold := some {
    metric := "months"
    cutoff := 12
    isHeadcountNotFTE := false
    description := "Periodicidad anual (12 meses) de reconocimientos médicos de aptitud."
  }
  citesCT := []
}

/-- Art. 143.- Facultativo que otorgará el certificado médico. -/
def art143 : ArticleRecord := {
  id := "143"
  artNum := 143
  titulo := "Título I"
  heading := "Facultativo que otorgará el certificado médico"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Los exámenes de aptitud serán efectuados y certificados por un facultativo del IESS sin costo alguno para los menores, padres o representantes."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 144.- Registro que deben llevar los empleadores. -/
def art144 : ArticleRecord := {
  id := "144"
  artNum := 144
  titulo := "Título I"
  heading := "Registro que deben llevar los empleadores"
  status := .reformado "Reformado por Ley 2006-39 Art. 10 (R.O. 250, 13-IV-2006)"
  category := .obligacionEmpleador
  summary := "Registro a disposición de Inspección del Trabajo de trabajadores >18 y <21 años en minas o canteras subterráneas, con nacimiento, ocupación, ingreso y certificado sin dato médico."
  monetaryUnit := .none
  threshold := some {
    metric := "age_years"
    cutoff := 21
    isHeadcountNotFTE := false
    description := "Registro patronal obligatorio para trabajadores >18 y <21 años en labores subterráneas."
  }
  citesCT := []
}

/-- Art. 145.- Registro a disposición de los trabajadores. -/
def art145 : ArticleRecord := {
  id := "145"
  artNum := 145
  titulo := "Título I"
  heading := "Registro a disposición de los trabajadores"
  status := .vigente
  category := .obligacionEmpleador
  summary := "Los empleadores pondrán a disposición de los trabajadores que lo solicitaren los datos del registro referido en el artículo anterior."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 146.- Derogado. -/
def art146 : ArticleRecord := {
  id := "146"
  artNum := 146
  titulo := "Título I"
  heading := "Derogado"
  status := .derogado "Derogado por Ley 2006-39 Art. 11 (R.O. 250, 13-IV-2006)"
  category := .derogado
  summary := "Artículo derogado expresamente por el artículo 11 de la Ley 2006-39 (R.O. 250, 13-IV-2006)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 147.- Registro especial que deben llevar quienes ocupen a adolescentes. -/
def art147 : ArticleRecord := {
  id := "147"
  artNum := 147
  titulo := "Título I"
  heading := "Registro especial que deben llevar quienes ocupen a adolescentes"
  status := .reformado "Sustituido por Ley 2006-39 Art. 12 (R.O. 250, 13-IV-2006)"
  category := .obligacionEmpleador
  summary := "Todo establecimiento con adolescentes de 15 a <18 años debe llevar registro especial (edad, labor, horario, salario y escolaridad) y remitir copia a la Dirección Regional."
  monetaryUnit := .none
  threshold := some {
    metric := "age_years"
    cutoff := 18
    isHeadcountNotFTE := false
    description := "Registro especial obligatorio para adolescentes trabajadores de 15 a <18 años."
  }
  citesCT := []
}

/-- Art. 148.- Sanciones. -/
def art148 : ArticleRecord := {
  id := "148"
  artNum := 148
  titulo := "Título I"
  heading := "Sanciones"
  status := .reformado "Reformado por Ley 2006-39 Art. 13 (R.O. 250, 13-IV-2006)"
  category := .sancionMulta
  summary := "Violaciones a Arts. 139 a 147 inclusive (incluye Art. 146 derogado) se sancionan con multas del Art. 628 CT más sanciones del Art. 95 CNA si conciernen adolescentes."
  monetaryUnit := .none
  threshold := none
  citesCT := ["139", "140", "141", "142", "143", "144", "145", "146", "147", "628"]
}

/-- Art. 149.- Accidentes o enfermedades de adolescentes atribuidos a culpa del empleador. -/
def art149 : ArticleRecord := {
  id := "149"
  artNum := 149
  titulo := "Título I"
  heading := "Accidentes o enfermedades de adolescentes atribuidos a culpa del empleador"
  status := .reformado "Reformado por Ley 2006-39 Art. 14 (R.O. 250, 13-IV-2006)"
  category := .riesgosTrabajo
  summary := "Accidente o enfermedad de mujer o varón menor de edad en labor prohibida o infracción presume de derecho culpa patronal e impone indemnización mínima del doble de la ordinaria."
  monetaryUnit := .wageMultiple 20000
  threshold := none
  citesCT := []
}

/-- Art. 150.- Días en que es prohibido trabajar. -/
def art150 : ArticleRecord := {
  id := "150"
  artNum := 150
  titulo := "Título I"
  heading := "Días en que es prohibido trabajar"
  status := .vigente
  category := .jornadaDescanso
  summary := "Prohíbese a los adolescentes el trabajo en los días sábados, domingos y en los de descanso obligatorio."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 151.- Inspección por las autoridades. -/
def art151 : ArticleRecord := {
  id := "151"
  artNum := 151
  titulo := "Título I"
  heading := "Inspección por las autoridades"
  status := .reformado "Reformado por Ley 2006-39 Art. 15 (R.O. 250, 13-IV-2006)"
  category := .procedimientoAutoridad
  summary := "Autoridades, jueces y juntas inspeccionan labores de 'adolescentes menores de 15 años' (sic) y disponen examen médico; CONEPTI monitorea; acta falsa acarrea destitución."
  monetaryUnit := .none
  threshold := some {
    metric := "age_years"
    cutoff := 15
    isHeadcountNotFTE := false
    description := "Inspección permanente; el texto dice 'adolescentes menores de quince años' pese a prohibición del Art. 134."
  }
  citesCT := []
}

/-- Art. 152.- Licencias remuneradas por maternidad y paternidad. -/
def art152 : ArticleRecord := {
  id := "152"
  artNum := 152
  titulo := "Título I"
  heading := "Licencia con remuneración por maternidad y paternidad"
  status := .reformado "Sustituido R.O. 528-S (2009); reformado R.O. 234-S (20-I-2023) y R.O. 309-S (12-V-2023)"
  category := .derechoBeneficio
  summary := "Maternidad: 12 semanas remuneradas (+10 días múltiples). Paternidad: 15 días (+5 múltiple/cesárea, +8 prematuro/especial, 25 enfermedad grave); padre hereda saldo si madre fallece."
  monetaryUnit := .none
  threshold := some {
    metric := "weeks"
    cutoff := 12
    isHeadcountNotFTE := false
    description := "12 semanas de licencia remunerada por maternidad y 15 días base por paternidad."
  }
  citesCT := []
}

/-- Art. 152.1.- Licencia o permiso sin remuneración para el cuidado de los hijos. -/
def art152_1 : ArticleRecord := {
  id := "152.1"
  artNum := 152
  titulo := "Título I"
  heading := "Licencia o permiso sin remuneración para el cuidado de los hijos"
  status := .reformado "Agregado R.O. 720-S (2016); sustituido Disp. Ref. 2da Cap. II (R.O. 309-S, 12-V-2023)"
  category := .derechoBeneficio
  summary := "Licencia voluntaria sin sueldo hasta 15 meses tras maternidad/paternidad o adopción; computa antigüedad; cesantía al día 61; reemplazo sin recargo 35% Art. 17; despido es ineficaz."
  monetaryUnit := .none
  threshold := some {
    metric := "months"
    cutoff := 15
    isHeadcountNotFTE := false
    description := "Hasta 15 meses de licencia opcional sin sueldo para cuidado de hijos; solicitud de cesantía en 3 días."
  }
  citesCT := ["17"]
}

/-- Art. 152.2.- Licencia por Adopción. -/
def art152_2 : ArticleRecord := {
  id := "152.2"
  artNum := 152
  titulo := "Título I"
  heading := "Licencia por Adopción"
  status := .reformado "Agregado R.O. 528-S (2009); sustituido Disp. Ref. 4ta Cap. II (R.O. 309-S, 12-V-2023)"
  category := .derechoBeneficio
  summary := "Los padres adoptivos tienen derecho a 30 días de licencia por adopción a partir del egreso de la entidad de acogimiento institucional."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 30
    isHeadcountNotFTE := false
    description := "30 días de licencia por adopción desde el egreso de acogimiento institucional."
  }
  citesCT := []
}

/-- Art. 155.2.- Licencia por Adopción (duplicado textual en R.O. 309-S, 12-V-2023). -/
def art155_2 : ArticleRecord := {
  id := "155.2"
  artNum := 155
  titulo := "Título I"
  heading := "Licencia por Adopción"
  status := .reformado "Numeración duplicada en R.O. 309-S (12-V-2023) respecto de Art. 152.2"
  category := .derechoBeneficio
  summary := "Reproduce textualmente la licencia de 30 días para padres adoptivos desde el egreso institucional, publicada con numeración anómala 155.2 en R.O. 309-S."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 30
    isHeadcountNotFTE := false
    description := "30 días de licencia por adopción (duplicación oficial de Art. 152.2 en R.O. 309-S)."
  }
  citesCT := []
}

/-- Art. 152.3.- Licencia o permiso sin remuneración (femicidio u otras muertes violentas). -/
def art152_3 : ArticleRecord := {
  id := "152.3"
  artNum := 152
  titulo := "Título I"
  heading := "Licencia o permiso sin remuneración"
  status := .reformado "Agregado por Ley s/n Disp. Ref. 8va num. 1 (R.O. 588-3S, 27-VI-2024)"
  category := .derechoBeneficio
  summary := "Trabajador calificado como sujeto procesal penal en casos de femicidio u otras muertes violentas por razones de género puede tomar licencia sin remuneración por acuerdo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 152.4.- Incentivos no económicos y licencia anexa por enfermedad degenerativa de hijos. -/
def art152_4 : ArticleRecord := {
  id := "152.4"
  artNum := 152
  titulo := "Título I"
  heading := "Incentivos no económicos"
  status := .reformado "Agregado Art. 11 Ley s/n (R.O. 64-5S, 20-VI-2025); incluye Art. innumerado (2) R.O. 528-S (2009)"
  category := .derechoBeneficio
  summary := "Certificados MDT de buenas prácticas por emplear personas con enfermedades raras o catastróficas; Art. innumerado (2) anexo otorga 25 días con sueldo por hijo hospitalizado o degenerativo."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 25
    isHeadcountNotFTE := false
    description := "25 días de licencia remunerada por hija o hijo hospitalizado o con patología degenerativa."
  }
  citesCT := []
}

/-- Art. 153.- Protección a la mujer embarazada. -/
def art153 : ArticleRecord := {
  id := "153"
  artNum := 153
  titulo := "Título I"
  heading := "Protección a la mujer embarazada"
  status := .reformado "Reformado por COGEP Disp. Ref. 6ta num. 2 (R.O. 506-S, 22-V-2015)"
  category := .terminacionIndemnizacion
  summary := "Prohíbe terminar contrato por embarazo o reemplazar definitivamente en las 12 semanas; remuneración completa y reintegro judicial inmediato si se despide en embarazo o lactancia."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 154.- Incapacidad para trabajar por enfermedad debida al embarazo o al parto. -/
def art154 : ArticleRecord := {
  id := "154"
  artNum := 154
  titulo := "Título I"
  heading := "Incapacidad para trabajar por enfermedad debida al embarazo o al parto"
  status := .reformado "Reformado Ley s/n Art. 24 (R.O. 483-3S, 20-IV-2015); innumerado lactancia derogado R.O. 309-S (2023)"
  category := .terminacionIndemnizacion
  summary := "Prohíbe terminar contrato por ausencia de hasta 1 año por enfermedad del embarazo/parto (sin sueldo tras 12 semanas, salvo Art. 14); prohíbe despido intempestivo salvo Art. 172."
  monetaryUnit := .none
  threshold := some {
    metric := "months"
    cutoff := 12
    isHeadcountNotFTE := false
    description := "Hasta 1 año (12 meses) de protección contra terminación por incapacidad derivada de embarazo o parto."
  }
  citesCT := ["14", "172"]
}

/-- Art. 155.- Guardería infantil y lactancia. -/
def art155 : ArticleRecord := {
  id := "155"
  artNum := 155
  titulo := "Título I"
  heading := "Guardería infantil y lactancia"
  status := .reformado "Reformado R.O. 797-2S (2012), Sent. CC 36-19-IN/21 (2021) y Disp. Ref. 3ra Cap. II (R.O. 309-S, 12-V-2023)"
  category := .derechoBeneficio
  summary := "Empresas permanentes con 50 o más trabajadores deben proveer guardería infantil gratuita (directa o terceros); madre lactante tiene jornada de 6 horas durante 15 meses post-licencia."
  monetaryUnit := .none
  threshold := some {
    metric := "headcount"
    cutoff := 50
    isHeadcountNotFTE := true
    description := "Umbral de 50 trabajadores por cabeza (no FTE) para obligación de guardería infantil; 6h/día por 15 meses en lactancia."
  }
  citesCT := []
}

/-- Art. 156.- Otras sanciones (y Arts. innumerados 1–5 de exámenes médicos de menores). -/
def art156 : ArticleRecord := {
  id := "156"
  artNum := 156
  titulo := "Título I"
  heading := "Otras sanciones"
  status := .reformado "Reformado Ley 2006-39 Art. 16 (2006); anexa Arts. innumerados 1-5 Ley 2006-40 (2006) y R.O. 483-3S (2015)"
  category := .sancionMulta
  summary := "Multas Art. 628 CT para trabajo de mujeres y Art. 95 CNA para menores (doble en reincidencia), pagadas al perjudicado; anexa 5 innumerados de exámenes médicos hasta los 21 años."
  monetaryUnit := .none
  threshold := some {
    metric := "age_years"
    cutoff := 21
    isHeadcountNotFTE := false
    description := "Exámenes médicos anuales gratuitos obligatorios hasta cumplir 21 años (Art. innumerado 2)."
  }
  citesCT := ["148", "628", "138", "143"]
}

/-- Art. 157.- Contrato de aprendizaje. -/
def art157 : ArticleRecord := {
  id := "157"
  artNum := 157
  titulo := "Título I"
  heading := "Contrato de aprendizaje"
  status := .vigente
  category := .modalidadEspecial
  summary := "Contrato de aprendizaje general dura hasta 1 año; para adolescentes hasta 2 años artesanal y 6 meses industrial/otro, con remuneración no menor al 80% de la del adulto."
  monetaryUnit := .wageMultiple 8000
  threshold := some {
    metric := "months"
    cutoff := 12
    isHeadcountNotFTE := false
    description := "Duración máxima general de 1 año (12 meses); adolescentes 2 años artesanal / 6 meses industrial; mínimo 80% del salario adulto."
  }
  citesCT := []
}

/-- Art. 158.- Contenido del contrato de aprendizaje. -/
def art158 : ArticleRecord := {
  id := "158"
  artNum := 158
  titulo := "Título I"
  heading := "Contenido del contrato de aprendizaje"
  status := .reformado "Reformado por Ley 2006-39 Art. 17 lits. a y b (R.O. 250, 13-IV-2006): doble numeral 4"
  category := .modalidadEspecial
  summary := "Exige especificar oficio y transferencia de conocimientos, duración, salario gradual o fijo, manutención/instrucción y declaración de haber cumplido 15 años (doble numeral 4)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 159.- Jornada del aprendiz. -/
def art159 : ArticleRecord := {
  id := "159"
  artNum := 159
  titulo := "Título I"
  heading := "Jornada del aprendiz"
  status := .vigente
  category := .jornadaDescanso
  summary := "La jornada del aprendiz se sujetará a las disposiciones relativas al trabajo en general y al de menores, en su caso."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 160.- Obligaciones del aprendiz. -/
def art160 : ArticleRecord := {
  id := "160"
  artNum := 160
  titulo := "Título I"
  heading := "Obligaciones del aprendiz"
  status := .vigente
  category := .obligacionTrabajador
  summary := "Obliga al aprendiz a obedecer enseñanzas, guardar respeto y buenas costumbres, cuidar materiales y herramientas, mantener reserva leal y procurar economía en la ejecución."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 161.- Obligaciones del empleador respecto al aprendiz. -/
def art161 : ArticleRecord := {
  id := "161"
  artNum := 161
  titulo := "Título I"
  heading := "Obligaciones del empleador respecto al aprendiz"
  status := .vigente
  category := .obligacionEmpleador
  summary := "Obliga a enseñar el oficio, pagar salario, guardar consideración, garantizar educación/salud/descanso, preferir al aprendiz en vacantes y otorgar certificado final."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 162.- Otras obligaciones de empleador y aprendiz. -/
def art162 : ArticleRecord := {
  id := "162"
  artNum := 162
  titulo := "Título I"
  heading := "Otras obligaciones de empleador y aprendiz"
  status := .vigente
  category := .modalidadEspecial
  summary := "Son también aplicables al empleador y al aprendiz las obligaciones generales de los artículos 42 y 45 de este Código, respectivamente."
  monetaryUnit := .none
  threshold := none
  citesCT := ["42", "45"]
}

/-- Art. 163.- Causales de despido al aprendiz. -/
def art163 : ArticleRecord := {
  id := "163"
  artNum := 163
  titulo := "Título I"
  heading := "Causales de despido al aprendiz"
  status := .vigente
  category := .terminacionIndemnizacion
  summary := "El empleador puede despedir al aprendiz sin responsabilidad por faltas graves de consideración (a él, familia o clientes) o por incapacidad manifiesta o negligencia habitual."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 164.- Causas por las que el aprendiz puede separarse. -/
def art164 : ArticleRecord := {
  id := "164"
  artNum := 164
  titulo := "Título I"
  heading := "Causas por las que el aprendiz puede separarse"
  status := .vigente
  category := .terminacionIndemnizacion
  summary := "Aprendiz puede separarse justificadamente por incumplimiento de reglas 1-4 del Art. 161 o inducción a acto ilícito/inmoral, con derecho a 1 mes de salario como indemnización."
  monetaryUnit := .wageMultiple 10000
  threshold := none
  citesCT := ["161"]
}

/-- Art. 165.- Porcentaje de aprendices en empresas. -/
def art165 : ArticleRecord := {
  id := "165"
  artNum := 165
  titulo := "Título I"
  heading := "Porcentaje de aprendices en empresas"
  status := .vigente
  category := .obligacionEmpleador
  summary := "Empresas industriales/fabriles/textiles deben admitir 5% a 15% de aprendices sobre el total de trabajadores (si <20 obreros, al menos 1) o pagar anualmente al SECAP el costo del 5%."
  monetaryUnit := .none
  threshold := some {
    metric := "headcount"
    cutoff := 20
    isHeadcountNotFTE := true
    description := "Umbral de <20 obreros exige >=1 aprendiz; empresas mayores exigen 5%-15% del total de trabajadores."
  }
  citesCT := []
}

/-- Art. 166.- Maestro de aprendiz. -/
def art166 : ArticleRecord := {
  id := "166"
  artNum := 166
  titulo := "Título I"
  heading := "Maestro de aprendiz"
  status := .vigente
  category := .obligacionEmpleador
  summary := "En las empresas industriales, manufactureras, fabriles o textiles, si el empleador no puede dirigir personalmente el aprendizaje, señalará a quien deba hacer de maestro."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 167.- Promoción del aprendiz. -/
def art167 : ArticleRecord := {
  id := "167"
  artNum := 167
  titulo := "Título I"
  heading := "Promoción del aprendiz"
  status := .vigente
  category := .derechoBeneficio
  summary := "El aprendiz podrá obtener en cualquier tiempo la categoría de operario u obrero calificado; si el empleador se opone, podrá pedir al Juez del Trabajo que lo sujete a examen."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 168.- Aprendizaje y remuneración. -/
def art168 : ArticleRecord := {
  id := "168"
  artNum := 168
  titulo := "Título I"
  heading := "Aprendizaje y remuneración"
  status := .reformado "Sustituido por Ley 2006-39 Art. 18 (R.O. 250, 13-IV-2006)"
  category := .modalidadEspecial
  summary := "Contratos de aprendizaje no excederán 10% de trabajadores (colisión con Art. 165); máx. 2 años artesanal y 6 meses industrial/otro; >=80% remuneración; conversión a indefinido."
  monetaryUnit := .wageMultiple 8000
  threshold := some {
    metric := "percent_bps"
    cutoff := 1000
    isHeadcountNotFTE := true
    description := "Tope máximo de 10% del número total de trabajadores de la empresa."
  }
  citesCT := []
}

/-! ## Executable Legal Rules (Pure Law, Arts. 118–168 CT) -/

/-- Art. 118 CT: Annual SBU adjustment — consensus value if reached, else IPC-projected increase. -/
def rule_art118_sbuFixing
    (consensusReached : Bool) (currentSbuCents agreedSbuCents : Cents)
    (projectedIpcBps : Bps) : Cents :=
  if consensusReached then agreedSbuCents
  else currentSbuCents + applyBps currentSbuCents projectedIpcBps

/-- Art. 128 lit. a CT: Fine imposed by Subsecretario for failing to provide data (25%–100% of SMVG = $4.00). -/
def rule_art128_utsFineCents (pctOfSmvg : Nat) : Cents :=
  (dollars 4 * pctOfSmvg) / 100

/-- Art. 130 CT: Any wage indexation tied to SBU or unified sectoral wage is legally null (`false`). -/
def rule_art130_indexationClauseValid (indexedToSbuOrSectoral : Bool) : Bool :=
  !indexedToSbuOrSectoral

/-- Art. 131 CT: Cumulative dollar amount incorporated from the $40/mo salary components (2001–2005). -/
def rule_art131_incorporatedCents (year : Nat) : Cents :=
  if year ≤ 2000 then 0
  else min 5 (year - 2000) * dollars 8

/-- Art. 131 CT: Remaining un-incorporated monthly component balance from the $40.00 pool. -/
def rule_art131_remainingCents (year : Nat) : Cents :=
  dollars 40 - rule_art131_incorporatedCents year

/-- Art. 132 CT: Frozen sum of cost-of-living compensation ($12) and complementary bonus ($28). -/
def rule_art132_frozenComponentsCents : Cents :=
  dollars 12 + dollars 28

/-- Art. 133 CT: Referential Salario Mínimo Vital General fixed at US $4.00. -/
def rule_art133_smvgCents : Cents :=
  dollars 4

/-- Art. 133.1 CT: Executive pay ceiling and non-deductible income-tax excess. -/
def rule_art133_1_nonDeductibleExcess
    (lowestCompanyWageCents executivePayCents : Cents) (maxMultiplier : Nat) : Cents :=
  let cap := lowestCompanyWageCents * maxMultiplier
  if executivePayCents > cap then executivePayCents - cap else 0

/-- Art. 134 CT: Minimum employment age is 15; violation requires double pay. -/
def rule_art134_employmentPermitted (age : Nat) : Bool :=
  age ≥ 15

def rule_art134_under15PenaltyWageCents (ordinaryWageCents : Cents) : Cents :=
  2 * ordinaryWageCents

/-- Art. 135 CT: Daily free school hours for workers aged 15..17 without basic education. -/
def rule_art135_schoolHoursRequired (age : Nat) (completedBasicEd : Bool) : Nat :=
  if 15 ≤ age && age < 18 && !completedBasicEd then 2 else 0

/-- Art. 136 CT: Adolescent workweek limits (≤ 6 h/day, ≤ 30 h/week, age ≥ 15). -/
def rule_art136_schedulePermitted (age dailyHours weeklyHours : Nat) : Bool :=
  age ≥ 15 && (age ≥ 18 || (dailyHours ≤ 6 && weeklyHours ≤ 30))

/-- Art. 137 CT: Night work prohibited for anyone under age 18. -/
def rule_art137_nightWorkPermitted (age : Nat) : Bool :=
  age ≥ 18

/-- Art. 139 CT: Manual load limit in pounds (`none` indicates statutory gap, e.g., women aged 19–20). -/
def rule_art139_maxLoadPounds (isFemale : Bool) (age : Nat) : Option Nat :=
  if !isFemale && 15 ≤ age && age ≤ 18 then some 25
  else if isFemale && 15 ≤ age && age ≤ 18 then some 20
  else if isFemale && age ≥ 21 then some 25
  else none

/-- Art. 141 CT: Underground mine/quarry work requires pre-employment exam for ages >18 and <21. -/
def rule_art141_undergroundExamRequired (age : Nat) (isUnderground : Bool) : Bool :=
  isUnderground && 18 < age && age < 21

/-- Art. 147 CT: Special adolescent employer register required for ages 15 to <18. -/
def rule_art147_registerRequired (age : Nat) : Bool :=
  15 ≤ age && age < 18

/-- Art. 149 CT: At least double ordinary occupational-risk indemnity if minor/woman injured in violation. -/
def rule_art149_minAccidentIndemnity (ordinaryIndemnityCents : Cents) (infraction : Bool) : Cents :=
  if infraction then 2 * ordinaryIndemnityCents else ordinaryIndemnityCents

/-- Art. 150 CT: Adolescents (<18) cannot work Saturdays, Sundays, or compulsory holidays. -/
def rule_art150_workPermittedOnDay (age : Nat) (isWeekendOrHoliday : Bool) : Bool :=
  !(age < 18 && isWeekendOrHoliday)

/-- Art. 152 CT: Paid maternity leave in days (12 weeks = 84 days, +10 days for multiple births). -/
def rule_art152_maternityLeaveDays (isMultipleBirth : Bool) : Nat :=
  84 + (if isMultipleBirth then 10 else 0)

/-- Art. 152 CT (R.O. 309-S, 12-V-2023): Paid paternity leave in days. -/
def rule_art152_paternityLeaveDays
    (isMultipleOrCesarean isPrematureOrSpecial isSevereOrDegenerative : Bool) : Nat :=
  if isSevereOrDegenerative then 25
  else 15 + (if isMultipleOrCesarean then 5 else 0) + (if isPrematureOrSpecial then 8 else 0)

/-- Art. 152.1 CT: Unpaid childcare leave ceiling (15 months) and Art. 17 replacement surcharge exemption (0 bps). -/
def rule_art152_1_maxUnpaidMonths : Nat := 15
def rule_art152_1_replacementSurchargeBps : Bps := 0

/-- Art. 152.2 & Art. 155.2 CT: Paid adoption leave (30 days). -/
def rule_art152_2_adoptionLeaveDays : Nat := 30
def rule_art155_2_adoptionLeaveDays : Nat := 30

/-- Art. 152.4 (unnumbered 2) CT: Paid leave for hospitalized or degenerative-illness child (25 days). -/
def rule_art152_4_childIllnessLeaveDays : Nat := 25

/-- Art. 155 CT: Daycare mandatory at ≥50 raw headcount; nursing mother works 6h/day for 15 months. -/
def rule_art155_daycareRequired (headcount : Nat) : Bool :=
  headcount ≥ 50

def rule_art155_lactationDailyHours (monthsAfterMaternityLeave : Nat) : Nat :=
  if monthsAfterMaternityLeave ≤ 15 then 6 else 8

/-- Art. 156 CT: Fine doubles on recidivism. -/
def rule_art156_fineCents (baseFineCents : Cents) (isRecidivism : Bool) : Cents :=
  if isRecidivism then 2 * baseFineCents else baseFineCents

/-- Art. 157 CT: Apprenticeship max duration (months) and 80% minimum wage for adolescents. -/
def rule_art157_maxDurationMonths (isAdolescent isArtisanal : Bool) : Nat :=
  if !isAdolescent then 12
  else if isArtisanal then 24
  else 6

def rule_art157_adolescentMinWageCents (adultWageCents : Cents) : Cents :=
  applyBps adultWageCents 8000

/-- Art. 164 CT: Apprentice separation indemnity equals 1 month of salary. -/
def rule_art164_separationIndemnityCents (monthlyWageCents : Cents) : Cents :=
  monthlyWageCents

/-- Art. 165 CT: Industrial apprentice quota (5%–15%, or ≥1 when headcount < 20). -/
def rule_art165_minApprentices (headcount : Nat) : Nat :=
  if headcount = 0 then 0
  else if headcount < 20 then 1
  else (headcount * 5) / 100

def rule_art165_maxApprentices (headcount : Nat) : Nat :=
  (headcount * 15) / 100

/-- Art. 168 CT: General apprenticeship cap (10% of headcount), duration, and 80% wage floor. -/
def rule_art168_maxApprentices (headcount : Nat) : Nat :=
  (headcount * 10) / 100

def rule_art168_maxDurationMonths (isArtisanal : Bool) : Nat :=
  if isArtisanal then 24 else 6

def rule_art168_minWageCents (correspondingWageCents : Cents) : Cents :=
  applyBps correspondingWageCents 8000

/-- Complete ordered list of all 58 articles in Título I, Caps. VII–VIII. -/
def articles : List ArticleRecord :=
  [ art117, art118, art119, art120, art121, art122, art123, art124, art125, art126
  , art127, art128, art129, art130, art131, art132, art133, art133_1, art134, art135
  , art136, art137, art138, art139, art140, art141, art142, art143, art144, art145
  , art146, art147, art148, art149, art150, art151, art152, art152_1, art152_2, art155_2
  , art152_3, art152_4, art153, art154, art155, art156, art157, art158, art159, art160
  , art161, art162, art163, art164, art165, art166, art167, art168 ]

/-! ## Verified Theorems (fully verified) -/

theorem count_exact : articles.length = 58 := by decide

theorem unique_ids : hasUniqueIds articles = true := by decide

theorem active_and_derogated_counts :
    (activeArticles articles).length = 57 ∧ (derogatedArticles articles).length = 1 := by
  decide

theorem art128_obsolete_smvg_fine_max_is_four_dollars :
    rule_art128_utsFineCents 100 = 400 ∧ rule_art128_utsFineCents 25 = 100 := by
  decide

theorem art131_incorporation_completes_by_2005 :
    rule_art131_incorporatedCents 2005 = rule_art132_frozenComponentsCents ∧
    rule_art131_remainingCents 2005 = 0 := by
  decide

theorem art136_displaced_ref_to_art119 :
    art136.citesCT = ["119"] ∧
    art119.heading = "Atribuciones del Consejo Nacional del Trabajo y Salarios" := by
  decide

theorem art139_women_19_20_statutory_gap :
    rule_art139_maxLoadPounds true 18 = some 20 ∧
    rule_art139_maxLoadPounds true 19 = none ∧
    rule_art139_maxLoadPounds true 20 = none ∧
    rule_art139_maxLoadPounds true 21 = some 25 := by
  decide

theorem art148_broken_ref_to_derogated_art146 :
    brokenDerogatedRefs articles = [("148", "146")] := by
  decide

theorem art152_paternity_2023_floor (m p d : Bool) :
    15 ≤ rule_art152_paternityLeaveDays m p d := by
  unfold rule_art152_paternityLeaveDays
  cases d <;> cases m <;> cases p <;> decide

theorem art152_2_and_art155_2_duplicate_adoption_leave :
    art152_2.id = "152.2" ∧ art155_2.id = "155.2" ∧
    rule_art152_2_adoptionLeaveDays = rule_art155_2_adoptionLeaveDays := by
  decide

theorem art155_daycare_headcount_cliff :
    rule_art155_daycareRequired 49 = false ∧
    rule_art155_daycareRequired 50 = true := by
  decide

theorem art165_vs_art168_quota_collisions :
    (rule_art165_minApprentices 5 = 1 ∧ rule_art168_maxApprentices 5 = 0) ∧
    (rule_art165_maxApprentices 100 = 15 ∧ rule_art168_maxApprentices 100 = 10) := by
  decide

end EcuadorLaborLaw.Corpus.TituloI_Cap7_8
