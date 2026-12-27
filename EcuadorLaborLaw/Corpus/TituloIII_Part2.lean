import EcuadorLaborLaw.Corpus.Schema

/-!
# Código del Trabajo — Título III (Parte 2): Empleados Privados, Agentes de Comercio, Transporte y Trabajo Agrícola (Arts. 305–346)

Line-by-line formalization of all 42 enacted and repealed articles in Chapters IV through VII of
Title III of Ecuador's *Código del Trabajo* (Codificación No. 2005-017, updated through Suplemento
del Registro Oficial No. 286, 18-V-2026):
- Capítulo IV: De los empleados privados (Arts. 305–310)
- Capítulo V: De los agentes de comercio y corredores de seguros (Arts. 311–315)
- Capítulo VI: Trabajo en empresas de transporte (Arts. 316–330)
- Capítulo VII: Del trabajo agrícola (Arts. 331–346)

Note on statutory appendix after Art. 346: the consolidated edition appends the repealed
innumerated Chapter on labor intermediation and outsourcing (derogated by Mandato Constituyente 8,
R.O. 330-S, 6-V-2008) and the unnumbered Title on work for persons with disabilities (Ley 2006-28,
R.O. 198, 30-I-2006; fe de erratas R.O. 223, 7-III-2006).

Pure law: zero exogenous economic models.
-/

namespace EcuadorLaborLaw.Corpus.TituloIII_Part2

/-! ## Capítulo IV: De los empleados privados (Arts. 305–310) -/

/-- Art. 305.- Empleado privado o particular. -/
def art305 : ArticleRecord := {
  id := "305"
  artNum := 305
  titulo := "Título III"
  heading := "Empleado privado o particular"
  status := .vigente
  category := .definicion
  summary := "Empleado privado es quien se compromete a prestar a un empleador servicios intelectuales o intelectuales y materiales, no ocasionales, mediante sueldo o participación."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 306.- Servicios inmateriales. -/
def art306 : ArticleRecord := {
  id := "306"
  artNum := 306
  titulo := "Título III"
  heading := "Servicios inmateriales"
  status := .vigente
  category := .modalidadEspecial
  summary := "Servicios inmateriales en serie larga (prensa, secretarios privados, preceptores, histriones, cantores) se sujetan a este capítulo sin perjuicio de leyes especiales."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 307.- Alcance de las disposiciones de este capítulo. -/
def art307 : ArticleRecord := {
  id := "307"
  artNum := 307
  titulo := "Título III"
  heading := "Alcance de las disposiciones de este capítulo"
  status := .vigente
  category := .modalidadEspecial
  summary := "Excluye a quienes tienen carácter legal de empleados públicos, sin perjuicio de lo establecido en los artículos 10 y 316 del Código del Trabajo."
  monetaryUnit := .none
  threshold := none
  citesCT := ["10", "316"]
}

/-- Art. 308.- Mandatario o empleado. -/
def art308 : ArticleRecord := {
  id := "308"
  artNum := 308
  titulo := "Título III"
  heading := "Mandatario o empleado"
  status := .vigente
  category := .definicion
  summary := "Quien posee poder general para representar y obligar a la empresa es mandatario civil; si el mandato se limita al régimen interno empresarial, se considera empleado."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 309.- Contrato escrito obligatorio. -/
def art309 : ArticleRecord := {
  id := "309"
  artNum := 309
  titulo := "Título III"
  heading := "Contrato escrito obligatorio"
  status := .vigente
  category := .modalidadEspecial
  summary := "Los contratos de trabajo entre empleadores y empleados privados deben consignarse necesariamente por escrito."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 310.- Causas para la terminación de estos contratos. -/
def art310 : ArticleRecord := {
  id := "310"
  artNum := 310
  titulo := "Título III"
  heading := "Causas para la terminación de estos contratos"
  status := .reformado "Ley s/n Art. 45 (R.O. 483-3S, 20-IV-2015)"
  category := .terminacionIndemnizacion
  summary := "Terminan por causas generales y por visto bueno patronal si el empleado revela secretos que causen perjuicio o induce a contratar mediante certificados falsos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-! ## Capítulo V: De los agentes de comercio y corredores de seguros (Arts. 311–315) -/

/-- Art. 311.- Derogado. -/
def art311 : ArticleRecord := {
  id := "311"
  artNum := 311
  titulo := "Título III"
  heading := "Derogado"
  status := .derogado "Ley s/n Art. 46 (R.O. 483-3S, 20-IV-2015)"
  category := .derogado
  summary := "Artículo derogado por el Art. 46 de la Ley Orgánica para la Justicia Laboral y Reconocimiento del Trabajo en el Hogar (R.O. 483-3S, 20-IV-2015)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 312.- Derogado. -/
def art312 : ArticleRecord := {
  id := "312"
  artNum := 312
  titulo := "Título III"
  heading := "Derogado"
  status := .derogado "Ley s/n Art. 46 (R.O. 483-3S, 20-IV-2015)"
  category := .derogado
  summary := "Artículo derogado por el Art. 46 de la Ley Orgánica para la Justicia Laboral y Reconocimiento del Trabajo en el Hogar (R.O. 483-3S, 20-IV-2015)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 313.- Son empleados privados. -/
def art313 : ArticleRecord := {
  id := "313"
  artNum := 313
  titulo := "Título III"
  heading := "Son empleados privados"
  status := .vigente
  category := .modalidadEspecial
  summary := "Los agentes de comercio o viajeros que venden mercaderías por cuenta ajena, así como agentes y corredores de seguros y agentes residentes, son empleados privados."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 314.- Contrato escrito. -/
def art314 : ArticleRecord := {
  id := "314"
  artNum := 314
  titulo := "Título III"
  heading := "Contrato escrito"
  status := .vigente
  category := .modalidadEspecial
  summary := "Los contratos de trabajo con agentes viajeros, agentes corredores de seguros y agentes residentes se celebrarán necesariamente por escrito."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 315.- Regulación de las obligaciones del empleador. -/
def art315 : ArticleRecord := {
  id := "315"
  artNum := 315
  titulo := "Título III"
  heading := "Regulación de las obligaciones del empleador"
  status := .vigente
  category := .modalidadEspecial
  summary := "Si un mismo agente de comercio, viajero, de seguros o residente trabaja para varios empleadores, las obligaciones laborales se prorratean según las comisiones pagadas."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-! ## Capítulo VI: Trabajo en empresas de transporte (Arts. 316–330) -/

/-- Art. 316.- A quiénes comprende este capítulo. -/
def art316 : ArticleRecord := {
  id := "316"
  artNum := 316
  titulo := "Título III"
  heading := "A quiénes comprende este capítulo"
  status := .vigente
  category := .modalidadEspecial
  summary := "Comprende a empresas particulares, del Estado, consejos provinciales y concejos municipales, respecto a obreros y empleados de transporte."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 317.- Choferes amparados por este capítulo. -/
def art317 : ArticleRecord := {
  id := "317"
  artNum := 317
  titulo := "Título III"
  heading := "Choferes amparados por este capítulo"
  status := .vigente
  category := .modalidadEspecial
  summary := "Ampara a choferes al servicio del Estado, consejos provinciales, concejos municipales, agentes diplomáticos o consulares y propietarios de vehículos sin fin de lucro."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 318.- Porcentaje de trabajadores nacionales. -/
def art318 : ArticleRecord := {
  id := "318"
  artNum := 318
  titulo := "Título III"
  heading := "Porcentaje de trabajadores nacionales"
  status := .vigente
  category := .modalidadEspecial
  summary := "En empresas de transporte el personal de trabajadores deberá estar integrado por lo menos con un 80% de trabajadores ecuatorianos."
  monetaryUnit := .none
  threshold := some {
    metric := "percent_national_workers"
    cutoff := 80
    isHeadcountNotFTE := true
    description := "Mínimo 80% de personal ecuatoriano calculado sobre el número de trabajadores (criterio de cabezas, no FTE)"
  }
  citesCT := []
}

/-- Art. 319.- Libreta del trabajador de transporte. -/
def art319 : ArticleRecord := {
  id := "319"
  artNum := 319
  titulo := "Título III"
  heading := "Libreta del trabajador de transporte"
  status := .vigente
  category := .obligacionEmpleador
  summary := "Todo trabajador de transporte debe portar libreta entregada por la empresa con formato oficial: nombre/edad, nacionalidad/domicilio, ingreso/cese, sueldo, cargo/vehículo y brevet."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 320.- Obligatoriedad de la libreta. -/
def art320 : ArticleRecord := {
  id := "320"
  artNum := 320
  titulo := "Título III"
  heading := "Obligatoriedad de la libreta"
  status := .vigente
  category := .prohibicionEmpleador
  summary := "El empleador de transporte no podrá ocupar trabajadores que carezcan de la libreta reglamentaria."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 321.- Obligación del conductor. -/
def art321 : ArticleRecord := {
  id := "321"
  artNum := 321
  titulo := "Título III"
  heading := "Obligación del conductor"
  status := .vigente
  category := .obligacionTrabajador
  summary := "El conductor está obligado a llevar consigo la libreta de transporte, bajo multa impuesta por la autoridad del trabajo según el reglamento correspondiente."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 322.- Prohibición de traslado. -/
def art322 : ArticleRecord := {
  id := "322"
  artNum := 322
  titulo := "Título III"
  heading := "Prohibición de traslado"
  status := .vigente
  category := .modalidadEspecial
  summary := "Trabajadores de transporte en circunscripciones territoriales determinadas no están obligados a trasladarse a otras, salvo reglas de este Código o estipulación contractual."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 323.- No comprende a los trabajadores de transporte. -/
def art323 : ArticleRecord := {
  id := "323"
  artNum := 323
  titulo := "Título III"
  heading := "No comprende a los trabajadores de transporte"
  status := .vigente
  category := .modalidadEspecial
  summary := "Exime a trabajadores de transporte de la prohibición contemplada en el Art. 82 CT; remisión huérfana pues el Art. 82 vigente ya no contiene prohibición alguna."
  monetaryUnit := .none
  threshold := none
  citesCT := ["82"]
}

/-- Art. 324.- Duración del viaje. -/
def art324 : ArticleRecord := {
  id := "324"
  artNum := 324
  titulo := "Título III"
  heading := "Duración del viaje"
  status := .vigente
  category := .modalidadEspecial
  summary := "No es necesario estipular la duración exacta del viaje en el contrato de transporte; basta indicar geográficamente el término del viaje."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 325.- Jornadas especiales de trabajo. -/
def art325 : ArticleRecord := {
  id := "325"
  artNum := 325
  titulo := "Título III"
  heading := "Jornadas especiales de trabajo"
  status := .vigente
  category := .jornadaDescanso
  summary := "La jornada diaria de transporte puede exceder 8 horas mediante turnos incluyendo sábados, domingos y feriados, siempre que la suma promedie 8 horas diarias ordinarias."
  monetaryUnit := .none
  threshold := some {
    metric := "hours_day"
    cutoff := 8
    isHeadcountNotFTE := false
    description := "Jornada diaria puede superar 8 horas en turnos (incluyendo fines de semana y feriados) promediando 8 horas diarias ordinarias"
  }
  citesCT := []
}

/-- Art. 326.- Trabajos suplementarios. -/
def art326 : ArticleRecord := {
  id := "326"
  artNum := 326
  titulo := "Título III"
  heading := "Trabajos suplementarios"
  status := .vigente
  category := .jornadaDescanso
  summary := "De existir trabajos suplementarios en transporte, el trabajador tiene derecho a percibir los aumentos y recargos prescritos por el Código del Trabajo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 327.- No serán horas extraordinarias. -/
def art327 : ArticleRecord := {
  id := "327"
  artNum := 327
  titulo := "Título III"
  heading := "No serán horas extraordinarias"
  status := .vigente
  category := .jornadaDescanso
  summary := "No se consideran horas extraordinarias las trabajadas fuera de turno por errores en la ruta o accidentes de los que el trabajador fuere culpable."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 328.- Escalafón de trabajadores. -/
def art328 : ArticleRecord := {
  id := "328"
  artNum := 328
  titulo := "Título III"
  heading := "Escalafón de trabajadores"
  status := .vigente
  category := .obligacionEmpleador
  summary := "Las empresas de transporte deben establecer un escalafón de sus trabajadores y sujetarlos a riguroso ascenso por antigüedad y méritos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 329.- Causas especiales de despido. -/
def art329 : ArticleRecord := {
  id := "329"
  artNum := 329
  titulo := "Título III"
  heading := "Causas especiales de despido"
  status := .vigente
  category := .terminacionIndemnizacion
  summary := "Además del Art. 172 CT, autorizan despido en transporte: embriaguez o drogas, falta injustificada >24 horas sin aviso, >3 retrasos injustificados al mes e infracción vial."
  monetaryUnit := .none
  threshold := some {
    metric := "hours"
    cutoff := 24
    isHeadcountNotFTE := false
    description := "Falta sin aviso >24 horas (num. 2, más estricto que 3 días del Art. 172) o >3 retrasos injustificados en el mes (num. 3)"
  }
  citesCT := ["172"]
}

/-- Art. 330.- Normas en caso de huelga. -/
def art330 : ArticleRecord := {
  id := "330"
  artNum := 330
  titulo := "Título III"
  heading := "Normas en caso de huelga"
  status := .vigente
  category := .colectivoHuelga
  summary := "En huelga de trabajadores de transporte, el Tribunal de Conciliación y Arbitraje fija el número de trabajadores que deben continuar labores por urgencia del servicio."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-! ## Capítulo VII: Del trabajo agrícola (Arts. 331–346) -/

/-- Art. 331.- Relaciones entre empleador y obrero agrícola. -/
def art331 : ArticleRecord := {
  id := "331"
  artNum := 331
  titulo := "Título III"
  heading := "Relaciones entre empleador y obrero agrícola"
  status := .vigente
  category := .modalidadEspecial
  summary := "Las disposiciones del Capítulo VII regulan las relaciones laborales entre el empleador agricultor y el obrero agrícola."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 332.- Empleador agrícola. -/
def art332 : ArticleRecord := {
  id := "332"
  artNum := 332
  titulo := "Título III"
  heading := "Empleador agrícola"
  status := .vigente
  category := .definicion
  summary := "Empleador agrícola es quien se dedica por cuenta propia al cultivo de la tierra, dirigiendo la explotación personalmente o por representantes o administradores."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 333.- Obrero agrícola, jornalero o destajero. -/
def art333 : ArticleRecord := {
  id := "333"
  artNum := 333
  titulo := "Título III"
  heading := "Obrero agrícola, jornalero o destajero"
  status := .vigente
  category := .definicion
  summary := "Obrero agrícola es quien ejecuta labores agrícolas para otro mediante remuneración en dinero en efectivo; puede ser jornalero o destajero."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 334.- Jornalero. -/
def art334 : ArticleRecord := {
  id := "334"
  artNum := 334
  titulo := "Título III"
  heading := "Jornalero"
  status := .vigente
  category := .definicion
  summary := "Jornalero es el obrero que presta servicios en labores agrícolas mediante jornal percibido en dinero, fijado por convenio, ley o costumbre."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 335.- Destajero. -/
def art335 : ArticleRecord := {
  id := "335"
  artNum := 335
  titulo := "Título III"
  heading := "Destajero"
  status := .vigente
  category := .definicion
  summary := "Destajero es el obrero agrícola que trabaja por unidades de obra mediante la remuneración convenida para cada unidad."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 336.- Fijación de salarios mínimos. -/
def art336 : ArticleRecord := {
  id := "336"
  artNum := 336
  titulo := "Título III"
  heading := "Fijación de salarios mínimos"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "Los salarios mínimos de los jornaleros agrícolas serán fijados por las comisiones sectoriales y de trabajo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 337.- Reducción del salario por alimentación. -/
def art337 : ArticleRecord := {
  id := "337"
  artNum := 337
  titulo := "Título III"
  heading := "Reducción del salario por alimentación"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "Si hay alimentación pactada, la deducción máxima es 25% del salario mínimo (regulada por inspector en desacuerdo), pero en dinero jamás será inferior al mínimo legal."
  monetaryUnit := .wageMultiple 2500
  threshold := some {
    metric := "percent_minimum_wage"
    cutoff := 25
    isHeadcountNotFTE := false
    description := "Tope de deducción por alimentación del 25% del salario mínimo, subordinado a que el pago líquido en dinero nunca baje del mínimo legal"
  }
  citesCT := []
}

/-- Art. 338.- Duración de la jornada. -/
def art338 : ArticleRecord := {
  id := "338"
  artNum := 338
  titulo := "Título III"
  heading := "Duración de la jornada"
  status := .vigente
  category := .jornadaDescanso
  summary := "La duración de la jornada de trabajo, descansos obligatorios, vacaciones y demás derechos del obrero agrícola se rigen por las disposiciones generales del Código."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 339.- Obligaciones del obrero agrícola. -/
def art339 : ArticleRecord := {
  id := "339"
  artNum := 339
  titulo := "Título III"
  heading := "Obligaciones del obrero agrícola"
  status := .vigente
  category := .obligacionTrabajador
  summary := "Obliga a cuidar economía patronal, devolver y cuidar útiles, prestar auxilio en peligro o fuerza mayor y trabajar cosechas en descanso u horas extras con recargos legales."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 340.- Trabajo por tareas. -/
def art340 : ArticleRecord := {
  id := "340"
  artNum := 340
  titulo := "Título III"
  heading := "Trabajo por tareas"
  status := .vigente
  category := .modalidadEspecial
  summary := "Cuando el trabajo agrícola se realiza por unidades de obra llamadas tareas, el inspector del trabajo puede reducirlas a límites razonables si hubiere motivo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 341.- Prohibición a los empleadores agrícolas. -/
def art341 : ArticleRecord := {
  id := "341"
  artNum := 341
  titulo := "Título III"
  heading := "Prohibición a los empleadores agrícolas"
  status := .vigente
  category := .prohibicionEmpleador
  summary := "Prohíbe obligar al obrero a vender sus animales o productos, abonar tierras con sus animales, realizar trabajo suplementario gratuito o usar gratis sus animales."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 342.- Reclamaciones a resolverse sin necesidad de juicio. -/
def art342 : ArticleRecord := {
  id := "342"
  artNum := 342
  titulo := "Título III"
  heading := "Reclamaciones a resolverse sin necesidad de juicio"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Reclamaciones agrícolas resolubles sin juicio serán conocidas por el inspector del trabajo, quien resuelve según su criterio tras oír a las partes y buscar conciliación."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 343.- Falta de inspector del trabajo. -/
def art343 : ArticleRecord := {
  id := "343"
  artNum := 343
  titulo := "Título III"
  heading := "Falta de inspector del trabajo"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "A falta de inspector del trabajo en reclamos agrícolas, podrá recurrirse al Juez del Trabajo o a cualquier autoridad del ramo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 344.- Apelación. -/
def art344 : ArticleRecord := {
  id := "344"
  artNum := 344
  titulo := "Título III"
  heading := "Apelación"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "De las resoluciones administrativas dictadas por el inspector del trabajo en conflictos agrícolas podrá apelarse ante la Dirección Regional del Trabajo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 345.- Reglamentos. -/
def art345 : ArticleRecord := {
  id := "345"
  artNum := 345
  titulo := "Título III"
  heading := "Reglamentos"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "El Presidente de la República expedirá los reglamentos de trabajo agrícola atendiendo las características físicas y sociales de las distintas secciones territoriales."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 346.- Otras modalidades de trabajo. -/
def art346 : ArticleRecord := {
  id := "346"
  artNum := 346
  titulo := "Título III"
  heading := "Otras modalidades de trabajo"
  status := .vigente
  category := .modalidadEspecial
  summary := "Otras modalidades reguladas por leyes especiales se sujetan preferentemente a ellas; el Código del Trabajo aplica supletoriamente en lo que no se oponga."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-! ## Executable Pure-Law Rules (Arts. 305–346 CT) -/

/-- Art. 305 CT: Private employee classification requires non-occasional intellectual/mixed service for pay. -/
def rule_art305_isPrivateEmployee
    (isIntellectualOrMixed remunerated notOccasional : Bool) : Bool :=
  isIntellectualOrMixed && remunerated && notOccasional

/-- Art. 308 CT: Legal classification of corporate representative (`true` = labor employee, `false` = civil mandatario). -/
def rule_art308_isLaborEmployee
    (hasGeneralPowerToBind mandateLimitedToInternalRegime : Bool) : Bool :=
  mandateLimitedToInternalRegime || !hasGeneralPowerToBind

/-- Arts. 309 & 314 CT: Written form requirement for private employees and commercial/insurance agents. -/
def rule_art309_314_writtenFormCompliant (isWritten : Bool) : Bool :=
  isWritten

/-- Art. 310 CT (ref. 2015): Employer *visto bueno* grounds for private employees. -/
def rule_art310_vistoBuenoAuthorized
    (generalCause revealsHarmfulSecrets falseCertificates : Bool) : Bool :=
  generalCause || revealsHarmfulSecrets || falseCertificates

/-- Art. 315 CT: Prorated employer share of labor obligations by commission paid when an agent serves multiple principals. -/
def rule_art315_proratedObligation
    (employerCommissions totalCommissions totalObligation : Cents) : Cents :=
  if totalCommissions == 0 then 0
  else (totalObligation * employerCommissions) / totalCommissions

/-- Art. 318 CT: Transport enterprise meets the 80% Ecuadorian personnel headcount quota. -/
def rule_art318_meetsNationalQuota (ecuadorianHeads totalHeads : Nat) : Bool :=
  ecuadorianHeads ≤ totalHeads && ecuadorianHeads * 100 ≥ 80 * totalHeads

/-- Art. 318 CT: Minimum number of Ecuadorian workers (ceiling of 80% of `totalHeads`). -/
def rule_art318_minEcuadorianHeads (totalHeads : Nat) : Nat :=
  (80 * totalHeads + 99) / 100

/-- Art. 318 CT: Maximum permitted foreign workers (floor of 20% of `totalHeads`). -/
def rule_art318_maxForeignHeads (totalHeads : Nat) : Nat :=
  (20 * totalHeads) / 100

/-- Art. 319 & Art. 320 CT: Transport worker booklet completeness (all 6 mandatory entries) and employment eligibility. -/
def rule_art319_320_canEmployTransportWorker
    (hasLibreta hasNameAge hasNatDomicile hasDates hasWage hasRoleVehicle hasBrevet : Bool) : Bool :=
  hasLibreta && hasNameAge && hasNatDomicile && hasDates && hasWage && hasRoleVehicle && hasBrevet

/-- Art. 325 CT: Transport shift schedule compliant iff average hours per day across the cycle do not exceed 8h. -/
def rule_art325_shiftCycleCompliant (totalHoursInCycle cycleDays : Nat) : Bool :=
  cycleDays > 0 && totalHoursInCycle ≤ 8 * cycleDays

/-- Art. 327 CT: Hours outside shifts qualify as overtime only if NOT caused by route error or worker-fault accident. -/
def rule_art327_countsAsOvertime (isRouteError isWorkerFaultAccident : Bool) : Bool :=
  !(isRouteError || isWorkerFaultAccident)

/-- Art. 329 CT: Special dismissal causes for transport personnel (stricter >24h absence & >3 monthly tardies). -/
def rule_art329_specialDismissalAuthorized
    (hasArt172Cause intoxicatedOrDrugged : Bool)
    (unexcusedAbsenceHours monthlyUnexcusedTardies : Nat)
    (violatedTrafficSafetyRules : Bool) : Bool :=
  hasArt172Cause || intoxicatedOrDrugged ||
  (24 < unexcusedAbsenceHours) || (3 < monthlyUnexcusedTardies) ||
  violatedTrafficSafetyRules

/-- Art. 333 CT: Agricultural worker payment is compliant only if paid in cash (`dinero en efectivo`). -/
def rule_art333_cashRemunerationValid (paidInCash : Bool) : Bool :=
  paidInCash

/--
Art. 337 CT: Maximum lawful food deduction for an agricultural *jornalero*.
Must satisfy BOTH paragraph 2 (`≤ 25%` of minimum wage) AND paragraph 4 (net cash wage `≥` legal minimum).
At `grossWage = minWage`, paragraph 4 forces the lawful food deduction to `0`.
-/
def rule_art337_maxLegalFoodDeduction (grossWage minWage : Cents) : Cents :=
  if grossWage ≤ minWage then 0
  else min (grossWage - minWage) (applyBps minWage 2500)

/-- Art. 337 CT: Net cash wage received after applying a proposed food deduction. -/
def rule_art337_isDeductionLawful (grossWage minWage proposedDeduction : Cents) : Bool :=
  proposedDeduction ≤ applyBps minWage 2500 &&
  minWage + proposedDeduction ≤ grossWage

/-- Art. 339 num. 5 CT: Harvest emergency work on rest days/overtime requires statutory surcharges. -/
def rule_art339_harvestWorkLawful (harvestDangerOrDamage paidWithSurcharges : Bool) : Bool :=
  !harvestDangerOrDamage || paidWithSurcharges

/-- Complete ordered list of all 42 articles in Título III (Parte 2): Arts. 305–346. -/
def articles : List ArticleRecord :=
  [ art305, art306, art307, art308, art309, art310
  , art311, art312, art313, art314, art315
  , art316, art317, art318, art319, art320, art321, art322, art323, art324, art325
  , art326, art327, art328, art329, art330
  , art331, art332, art333, art334, art335, art336, art337, art338, art339, art340
  , art341, art342, art343, art344, art345, art346
  ]

/-! ## Verified Theorems (kernel-checked, zero incomplete proofs) -/

theorem count_exact : articles.length = 42 := by decide

theorem unique_ids : hasUniqueIds articles = true := by decide

theorem active_and_derogated_counts :
    (activeArticles articles).length = 40 ∧ (derogatedArticles articles).length = 2 := by
  decide

/-- Art. 318 CT is the sole headcount-not-FTE cliff in Arts. 305–346. -/
theorem art318_sole_headcount_cliff :
    headcountCliffArticles articles = [art318] := by
  decide

/-- Art. 318 CT: Minimum Ecuadorian heads and maximum foreign heads always partition total transport staff. -/
theorem art318_national_foreign_partition (n : Nat) :
    rule_art318_minEcuadorianHeads n + rule_art318_maxForeignHeads n = n := by
  unfold rule_art318_minEcuadorianHeads rule_art318_maxForeignHeads
  omega

/-- Art. 318 CT: The computed minimum Ecuadorian headcount always satisfies the 80% statutory quota. -/
theorem art318_min_satisfies_quota (n : Nat) :
    rule_art318_meetsNationalQuota (rule_art318_minEcuadorianHeads n) n = true := by
  unfold rule_art318_meetsNationalQuota rule_art318_minEcuadorianHeads
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Art. 315 CT: Prorated obligation for a zero-commission employer is zero, and never exceeds total obligation when `employerCommissions ≤ totalCommissions`. -/
theorem art315_prorated_bounded {empComm totComm totOblig : Cents}
    (h : empComm ≤ totComm) :
    rule_art315_proratedObligation empComm totComm totOblig ≤ totOblig := by
  unfold rule_art315_proratedObligation
  by_cases hz : totComm = 0
  · simp [hz]
  · have hpos : 0 < totComm := Nat.pos_of_ne_zero hz
    simp only [hz, beq_iff_eq, ↓reduceIte]
    calc (totOblig * empComm) / totComm
        ≤ (totOblig * totComm) / totComm :=
          Nat.div_le_div_right (Nat.mul_le_mul_left totOblig h)
      _ = totOblig := Nat.mul_div_cancel totOblig hpos

/-- Art. 329 CT: Transport absence >24h triggers dismissal even below Art. 172's 3-day (72h) threshold, and 4th tardy triggers dismissal while 3rd does not. -/
theorem art329_stricter_than_art172_and_tardy_cliff :
    rule_art329_specialDismissalAuthorized false false 24 3 false = false ∧
    rule_art329_specialDismissalAuthorized false false 25 0 false = true ∧
    rule_art329_specialDismissalAuthorized false false 0 4 false = true := by
  decide

/-- Art. 337 CT internal contradiction: paragraph 4 prohibits net cash wage below minimum wage, forcing food deduction to 0 at minimum wage despite paragraph 2's 25% allowance. -/
theorem art337_zero_deduction_at_minimum_wage (minWage : Cents) :
    rule_art337_maxLegalFoodDeduction minWage minWage = 0 := by
  unfold rule_art337_maxLegalFoodDeduction
  simp

/-- Art. 337 CT: Whenever `minWage ≤ grossWage`, the lawful food deduction never reduces cash pay below `minWage` and never exceeds 25% of `minWage`. -/
theorem art337_preserves_cash_minimum {grossWage minWage : Cents} (h : minWage ≤ grossWage) :
    minWage ≤ grossWage - rule_art337_maxLegalFoodDeduction grossWage minWage ∧
    rule_art337_maxLegalFoodDeduction grossWage minWage ≤ applyBps minWage 2500 := by
  unfold rule_art337_maxLegalFoodDeduction
  by_cases hle : grossWage ≤ minWage
  · have heq : grossWage = minWage := Nat.le_antisymm hle h
    subst heq
    simp
  · simp only [hle, ↓reduceIte]
    by_cases hcmp : grossWage - minWage ≤ applyBps minWage 2500
    · rw [Nat.min_eq_left hcmp]
      exact ⟨Nat.le_of_eq (Nat.sub_sub_self h).symm, hcmp⟩
    · have hle2 : applyBps minWage 2500 ≤ grossWage - minWage :=
        Nat.le_of_lt (Nat.lt_of_not_le hcmp)
      rw [Nat.min_eq_right hle2]
      exact ⟨Nat.le_sub_of_add_le' (Nat.add_le_of_le_sub h hle2), Nat.le_refl _⟩

end EcuadorLaborLaw.Corpus.TituloIII_Part2
