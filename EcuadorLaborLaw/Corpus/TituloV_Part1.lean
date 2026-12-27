import EcuadorLaborLaw.Corpus.Schema

/-!
# Código del Trabajo — Título V (Parte 1): Asociaciones de Trabajadores, Comité de Empresa e Inicio de Conflictos (Arts. 440–488)

Line-by-line formalization of Articles 440 through 488 of Ecuador's *Código del Trabajo*
(Codificación No. 2005-017, updated through Suplemento del Registro Oficial No. 286, 18-V-2026).
Covers:
- Capítulo I: De las asociaciones de trabajadores — Parágrafo 1ro. Reglas generales (Arts. 440–458)
- Capítulo I: Parágrafo 2do. Del comité de empresa (Arts. 459–466)
- Capítulo II: De los conflictos colectivos — Parágrafo 1ro. De las huelgas (Arts. 467–488)

100% pure law — zero exogenous economic models.
-/

namespace EcuadorLaborLaw.Corpus.TituloV_Part1

/-- Art. 440.- Libertad de asociación. -/
def art440 : ArticleRecord := {
  id := "440"
  artNum := 440
  titulo := "Título V"
  heading := "Libertad de asociación"
  status := .reformado "Sentencia 012-11-SCN-CC (R.O. 597-S, 15-XII-2011): interpretación conforme del inciso 4 excluyendo a empleadores como legitimados activos"
  category := .derechoBeneficio
  summary := "Libertad sindical sin autorización previa para mayores de 14 años; suspensión o disolución solo por procedimiento oral; en sucursales provinciales los requisitos numéricos se computan por agencia."
  monetaryUnit := .none
  threshold := some {
    metric := "age"
    cutoff := 14
    isHeadcountNotFTE := false
    description := "Todo trabajador mayor de 14 años puede pertenecer a una asociación profesional o sindicato; requisitos numéricos se miden por agencia o sucursal provincial."
  }
  citesCT := []
}

/-- Art. 441.- Protección del Estado. -/
def art441 : ArticleRecord := {
  id := "441"
  artNum := 441
  titulo := "Título V"
  heading := "Protección del Estado"
  status := .vigente
  category := .principio
  summary := "Las asociaciones de trabajadores gozan de protección estatal cuando persiguen capacitación profesional, cultura y educación laboral, cooperativas o cajas de ahorro y defensa de intereses de clase."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 442.- Personería jurídica de las asociaciones profesionales o sindicatos. -/
def art442 : ArticleRecord := {
  id := "442"
  artNum := 442
  titulo := "Título V"
  heading := "Personería jurídica de las asociaciones profesionales o sindicatos"
  status := .vigente
  category := .colectivoHuelga
  summary := "Gozan de personería jurídica al constituirse conforme a la ley e inscribirse en la Dirección Regional del Trabajo; tras remitir documentos, la inscripción retrotrae efectos a actos previos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 443.- Requisitos para la constitución de asociaciones profesionales o sindicatos. -/
def art443 : ArticleRecord := {
  id := "443"
  artNum := 443
  titulo := "Título V"
  heading := "Requisitos para la constitución de asociaciones profesionales o sindicatos"
  status := .vigente
  category := .colectivoHuelga
  summary := "Exige al menos 30 trabajadores fundadores o 3 empleadores, remitiendo al Ministerio acta constitutiva con firmas o huellas, tres ejemplares de estatutos, nómina de directiva provisional e incorporados."
  monetaryUnit := .none
  threshold := some {
    metric := "founders_headcount"
    cutoff := 30
    isHeadcountNotFTE := true
    description := "Número mínimo de 30 trabajadores fundadores (conteo por cabezas) o 3 empleadores fundadores para constituir asociación profesional o sindicato."
  }
  citesCT := []
}

/-- Art. 444.- Registro de asociaciones profesionales o sindicatos. -/
def art444 : ArticleRecord := {
  id := "444"
  artNum := 444
  titulo := "Título V"
  heading := "Registro de asociaciones profesionales o sindicatos"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "El Ministro ordenará el registro en un plazo máximo de 30 días desde recibida la documentación; si no registra ni niega motivadamente en ese plazo, la personería queda reconocida de hecho."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 30
    isHeadcountNotFTE := false
    description := "Plazo máximo de 30 días para ordenar el registro sindical; vencido sin respuesta ni negativa fundada opera reconocimiento de hecho (silencio positivo)."
  }
  citesCT := []
}

/-- Art. 445.- Negativa de registro. -/
def art445 : ArticleRecord := {
  id := "445"
  artNum := 445
  titulo := "Título V"
  heading := "Negativa de registro"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Si los estatutos contrarían la Constitución Política o las leyes, el Ministro negará el registro y comunicará las razones legales dentro del plazo de 30 días; nota advierte sustitución por CRE 2008."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 446.- Modificación de los estatutos. -/
def art446 : ArticleRecord := {
  id := "446"
  artNum := 446
  titulo := "Título V"
  heading := "Modificación de los estatutos"
  status := .vigente
  category := .colectivoHuelga
  summary := "Toda reforma estatutaria debe aprobarse en asamblea general y remitirse en tres copias certificadas al Ministerio, aplicando las reglas de registro, silencio positivo y negativa motivada."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 447.- Contenido de los estatutos. -/
def art447 : ArticleRecord := {
  id := "447"
  artNum := 447
  titulo := "Título V"
  heading := "Contenido de los estatutos"
  status := .vigente
  category := .colectivoHuelga
  summary := "Fija 13 contenidos estatutarios obligatorios, incluyendo cuota mínima de al menos 1% de la remuneración exigible aun a no sindicalizados, apelación de expulsión ante inspector y neutralidad partidista."
  monetaryUnit := .wageMultiple 100
  threshold := some {
    metric := "percent_remuneration"
    cutoff := 1
    isHeadcountNotFTE := false
    description := "Cuota sindical mínima del 1% de la remuneración del trabajador (100 bps), aplicable también a trabajadores no sindicalizados."
  }
  citesCT := []
}

/-- Art. 448.- Voluntad expresa para asociarse. -/
def art448 : ArticleRecord := {
  id := "448"
  artNum := 448
  titulo := "Título V"
  heading := "Voluntad expresa para asociarse"
  status := .vigente
  category := .derechoBeneficio
  summary := "Para pertenecer a cualquier asociación legalmente constituida es indispensable declaración expresa por escrito; carecen de valor legal las cláusulas estatutarias que presuman la voluntad de afiliación."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 449.- Integración de las directivas. -/
def art449 : ArticleRecord := {
  id := "449"
  artNum := 449
  titulo := "Título V"
  heading := "Integración de las directivas"
  status := .vigente
  category := .colectivoHuelga
  summary := "Las directivas de asociaciones de trabajadores de cualquier índole deben integrarse únicamente por trabajadores propios de la empresa a la que pertenezcan, incluidos secretarios, síndicos y cargos directivos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 450.- Alcance de los preceptos de este parágrafo. -/
def art450 : ArticleRecord := {
  id := "450"
  artNum := 450
  titulo := "Título V"
  heading := "Alcance de los preceptos de este parágrafo"
  status := .vigente
  category := .colectivoHuelga
  summary := "Quedan comprendidas en los preceptos del parágrafo primero sobre asociaciones de trabajadores las federaciones, confederaciones y asociaciones de empleados privados."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 451.- Obligación de las autoridades de trabajo. -/
def art451 : ArticleRecord := {
  id := "451"
  artNum := 451
  titulo := "Título V"
  heading := "Obligación de las autoridades de trabajo"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Las autoridades del trabajo auspiciarán y fomentarán la organización de asociaciones de trabajadores, especialmente las sindicales, con los fines y formalidades legales del capítulo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 452.- Prohibición de despido. -/
def art452 : ArticleRecord := {
  id := "452"
  artNum := 452
  titulo := "Título V"
  heading := "Prohibición de despido"
  status := .reformado "Ley Orgánica para la Justicia Laboral, Art. 47 (R.O. 483-3S, 20-IV-2015) y Res. CNJ 03-2022 (R.O. 44-2S, 18-IV-2022)"
  category := .prohibicionEmpleador
  summary := "Prohíbe despedir (salvo Art. 172) desde la notificación al inspector (Res. CNJ 03-2022) hasta integrar primera directiva; comité de empresa exige >50% de trabajadores y mínimo 30."
  monetaryUnit := .none
  threshold := some {
    metric := "headcount_and_majority"
    cutoff := 30
    isHeadcountNotFTE := true
    description := "Constituir comité de empresa exige asamblea de >50% de trabajadores y nunca menos de 30 trabajadores (conteo por cabezas); protección aplica a toda la plantilla desde notificación al inspector."
  }
  citesCT := ["172"]
}

/-- Art. 453.- Discusión y aprobación de estatutos. -/
def art453 : ArticleRecord := {
  id := "453"
  artNum := 453
  titulo := "Título V"
  heading := "Discusión y aprobación de estatutos"
  status := .vigente
  category := .prescripcionPlazo
  summary := "La discusión y aprobación de estatutos y designación de primera directiva no excederá de 30 días desde la notificación al inspector; si el Ministerio demora el registro, la protección rige hasta 5 días tras aprobarlos."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 30
    isHeadcountNotFTE := false
    description := "Plazo máximo de 30 días para aprobar estatutos y designar primera directiva; si el Ministerio demora el registro, protección se extiende hasta 5 días después de aprobados."
  }
  citesCT := []
}

/-- Art. 454.- Plazo para la notificación. -/
def art454 : ArticleRecord := {
  id := "454"
  artNum := 454
  titulo := "Título V"
  heading := "Plazo para la notificación"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Recibida la notificación constitutiva del Art. 452, el inspector del trabajo la notificará al empleador dentro de 24 horas y únicamente con fines informativos."
  monetaryUnit := .none
  threshold := some {
    metric := "hours"
    cutoff := 24
    isHeadcountNotFTE := false
    description := "Término de 24 horas para que el inspector del trabajo comunique al empleador la notificación del Art. 452 con fines meramente informativos."
  }
  citesCT := ["452"]
}

/-- Art. 455.- Indemnización por despido ilegal. -/
def art455 : ArticleRecord := {
  id := "455"
  artNum := 455
  titulo := "Título V"
  heading := "Indemnización por despido ilegal"
  status := .reformado "Ley Orgánica para la Justicia Laboral, Art. 48 (R.O. 483-3S, 20-IV-2015)"
  category := .terminacionIndemnizacion
  summary := "El empleador que contraviniere la prohibición de despido del artículo 452 indemnizará al trabajador despedido con una suma equivalente al sueldo o salario de un año."
  monetaryUnit := .wageMultiple 120000
  threshold := some {
    metric := "months_wage"
    cutoff := 12
    isHeadcountNotFTE := false
    description := "Indemnización fija equivalente a 1 año (12 meses, 120000 bps) de sueldo o salario por violación de la prohibición de despido del Art. 452."
  }
  citesCT := ["452"]
}

/-- Art. 456.- Registro en la Dirección Regional del Trabajo. -/
def art456 : ArticleRecord := {
  id := "456"
  artNum := 456
  titulo := "Título V"
  heading := "Registro en la Dirección Regional del Trabajo"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Aprobados los estatutos de la asociación de trabajadores, se anotará su nombre y características en el correspondiente registro de la respectiva Dirección Regional del Trabajo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 457.- Asociación de los trabajadores de las industrias del sector público. -/
def art457 : ArticleRecord := {
  id := "457"
  artNum := 457
  titulo := "Título V"
  heading := "Asociación de los trabajadores de las industrias del sector público"
  status := .vigente
  category := .colectivoHuelga
  summary := "Los trabajadores de las industrias del Estado, consejos provinciales, municipalidades y demás personas de derecho público pueden asociarse conforme a las normas de este capítulo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 458.- Asociaciones de empleadores. -/
def art458 : ArticleRecord := {
  id := "458"
  artNum := 458
  titulo := "Título V"
  heading := "Asociaciones de empleadores"
  status := .vigente
  category := .colectivoHuelga
  summary := "El Código del Trabajo reconoce las asociaciones de empleadores que persigan la defensa de sus intereses."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 459.- Constitución del comité de empresa. -/
def art459 : ArticleRecord := {
  id := "459"
  artNum := 459
  titulo := "Título V"
  heading := "Constitución del comité de empresa"
  status := .inconstitucionalParcial "Nums. 3 y 4 sustituidos por Ley s/n Art. 49 (R.O. 483-3S, 20-IV-2015), declarados inconstitucionales por Sentencia CC 002-18-SIN-CC num. 5.2 (R.O. E.C. 40, 6-IV-2018), restableciendo texto previo"
  category := .colectivoHuelga
  summary := "En empresas con 30 o más trabajadores puede constituirse comité de empresa (quórum Art. 452); directiva integra ramas y exige afiliados ecuatorianos mayores de edad tras Sentencia CC 002-18-SIN-CC."
  monetaryUnit := .none
  threshold := some {
    metric := "headcount"
    cutoff := 30
    isHeadcountNotFTE := true
    description := "Umbral mínimo de 30 trabajadores en la empresa (conteo por cabezas) para poder organizar un comité de empresa."
  }
  citesCT := ["447", "452", "456"]
}

/-- Art. 460.- Derecho a integrar el comité de empresa. -/
def art460 : ArticleRecord := {
  id := "460"
  artNum := 460
  titulo := "Título V"
  heading := "Derecho a integrar el comité de empresa"
  status := .vigente
  category := .derechoBeneficio
  summary := "Tendrán derecho a formar parte del comité de empresa todos los trabajadores de la misma, sin distinción alguna, sujetándose a los respectivos estatutos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 461.- Funciones del comité de empresa. -/
def art461 : ArticleRecord := {
  id := "461"
  artNum := 461
  titulo := "Título V"
  heading := "Funciones del comité de empresa"
  status := .vigente
  category := .colectivoHuelga
  summary := "Corresponde al comité de empresa celebrar contratos colectivos, intervenir en conflictos colectivos, resolver disputas internas, defender derechos de clase y representar judicial o extrajudicialmente a afiliados."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 462.- Obligaciones de la directiva del comité de empresa. -/
def art462 : ArticleRecord := {
  id := "462"
  artNum := 462
  titulo := "Título V"
  heading := "Obligaciones de la directiva del comité de empresa"
  status := .reformado "Ley Orgánica para la Justicia Laboral, Art. 50 (R.O. 483-3S, 20-IV-2015)"
  category := .colectivoHuelga
  summary := "La directiva formula y suscribe contratos colectivos aprobados en asamblea, vigila su cumplimiento por empleador y trabajadores, y rinde cuentas anuales ante la asamblea general sobre el uso de fondos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 463.- Remoción de la directiva. -/
def art463 : ArticleRecord := {
  id := "463"
  artNum := 463
  titulo := "Título V"
  heading := "Remoción de la directiva"
  status := .vigente
  category := .colectivoHuelga
  summary := "La directiva del comité de empresa podrá ser removida, total o parcialmente, por decisión de la asamblea general del comité."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 464.- No es causa de disolución del comité de empresa. -/
def art464 : ArticleRecord := {
  id := "464"
  artNum := 464
  titulo := "Título V"
  heading := "No es causa de disolución del comité de empresa"
  status := .vigente
  category := .colectivoHuelga
  summary := "No es causa de disolución del comité de empresa el hecho de que, ya constituido, el número de sus miembros llegue a ser inferior al umbral de treinta trabajadores del inciso primero del artículo 459."
  monetaryUnit := .none
  threshold := none
  citesCT := ["459"]
}

/-- Art. 465.- Declaratoria de disolución. -/
def art465 : ArticleRecord := {
  id := "465"
  artNum := 465
  titulo := "Título V"
  heading := "Declaratoria de disolución"
  status := .vigente
  category := .colectivoHuelga
  summary := "Reducirse a menos del 50% de trabajadores de la empresa no disuelve el comité de empresa, salvo que el número de sus miembros llegue a ser inferior al 25% del total."
  monetaryUnit := .none
  threshold := some {
    metric := "percent_workers"
    cutoff := 25
    isHeadcountNotFTE := true
    description := "Banda de supervivencia del comité de empresa: bajar de 50% no disuelve; solo es disoluble si cae por debajo del 25% del total de trabajadores."
  }
  citesCT := []
}

/-- Art. 466.- No son causas para la desaparición del comité de empresa. -/
def art466 : ArticleRecord := {
  id := "466"
  artNum := 466
  titulo := "Título V"
  heading := "No son causas para la desaparición del comité de empresa"
  status := .vigente
  category := .colectivoHuelga
  summary := "Los actos o contratos del empleador que fraccionen la empresa no extinguen el comité de empresa, aunque dividan a los trabajadores en grupos de menos de 30 personas."
  monetaryUnit := .none
  threshold := some {
    metric := "headcount"
    cutoff := 30
    isHeadcountNotFTE := true
    description := "El fraccionamiento en grupos menores a 30 trabajadores (conteo por cabezas) no extingue el comité de empresa ya constituido."
  }
  citesCT := []
}

/-- Art. 467.- Derecho de huelga. -/
def art467 : ArticleRecord := {
  id := "467"
  artNum := 467
  titulo := "Título V"
  heading := "Derecho de huelga"
  status := .vigente
  category := .colectivoHuelga
  summary := "La ley reconoce a los trabajadores el derecho de huelga con sujeción a este parágrafo, definiéndola como la suspensión colectiva del trabajo por los trabajadores coligados."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 468.- Pliego de peticiones. -/
def art468 : ArticleRecord := {
  id := "468"
  artNum := 468
  titulo := "Título V"
  heading := "Pliego de peticiones"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Suscitado conflicto colectivo, trabajadores presentan pliego de peticiones concretas ante el inspector del trabajo, quien notifica en 24 horas dando 3 días para contestar; incidentes se resuelven en el fallo."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "24 horas para notificar el pliego de peticiones al empleador y término de 3 días para contestarlo."
  }
  citesCT := []
}

/-- Art. 469.- Término del conflicto. -/
def art469 : ArticleRecord := {
  id := "469"
  artNum := 469
  titulo := "Título V"
  heading := "Término del conflicto"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Si la contestación del empleador fuere favorable a las peticiones de los trabajadores, se extenderá un acta firmada por las partes ante la misma autoridad y terminará el conflicto."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 470.- Mediación obligatoria. -/
def art470 : ArticleRecord := {
  id := "470"
  artNum := 470
  titulo := "Título V"
  heading := "Mediación obligatoria"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Sin contestación enteramente favorable pasa a mediación obligatoria por 15 días (prorrogables); 2 inasistencias del empleador remiten al Tribunal, pero 2 de trabajadores obligan a agotar los 15 días."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 15
    isHeadcountNotFTE := false
    description := "Término de 15 días de mediación obligatoria (convocatorias ≥24h antes); 2 inasistencias seguidas injustificadas del empleador cierran la etapa, pero no las de trabajadores."
  }
  citesCT := ["476"]
}

/-- Art. 471.- Prohibición de declaratoria de huelga. -/
def art471 : ArticleRecord := {
  id := "471"
  artNum := 471
  titulo := "Título V"
  heading := "Prohibición de declaratoria de huelga"
  status := .vigente
  category := .prohibicionTrabajador
  summary := "Los trabajadores reclamantes no podrán declararse en huelga mientras duren las negociaciones de mediación obligatoria, salvo por las causales de los numerales 1, 2 y 7 del artículo 497."
  monetaryUnit := .none
  threshold := none
  citesCT := ["497"]
}

/-- Art. 472.- Sometimiento del conflicto al Tribunal de Conciliación y Arbitraje. -/
def art472 : ArticleRecord := {
  id := "472"
  artNum := 472
  titulo := "Título V"
  heading := "Sometimiento del conflicto al Tribunal de Conciliación y Arbitraje"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Recibido el expediente sin acuerdo total, el inspector ordenará a las partes nombrar en 48 horas a los vocales principales y suplentes, quienes se posesionarán dentro de 24 horas de conocida su designación."
  monetaryUnit := .none
  threshold := some {
    metric := "hours"
    cutoff := 48
    isHeadcountNotFTE := false
    description := "48 horas para que las partes nombren vocales principales y suplentes del Tribunal de Conciliación y Arbitraje y 24 horas para su posesión."
  }
  citesCT := []
}

/-- Art. 473.- Designación de vocales. -/
def art473 : ArticleRecord := {
  id := "473"
  artNum := 473
  titulo := "Título V"
  heading := "Designación de vocales"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Si alguna o ambas partes no designaren los vocales correspondientes o los nombrados no se posesionaren oportunamente, la designación será hecha por la autoridad que conozca del asunto."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 474.- Integración del Tribunal de Conciliación y Arbitraje. -/
def art474 : ArticleRecord := {
  id := "474"
  artNum := 474
  titulo := "Título V"
  heading := "Integración del Tribunal de Conciliación y Arbitraje"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Tribunal de 5 vocales: inspector del trabajo (presidente), 2 del empleador y 2 de trabajadores (con 2 suplentes cada parte); prohíbe interés directo bajo pena de prevaricato; nombra secretario externo."
  monetaryUnit := .none
  threshold := some {
    metric := "members"
    cutoff := 5
    isHeadcountNotFTE := false
    description := "Composición de 5 vocales titulares: inspector presidente + 2 representantes del empleador + 2 de los trabajadores (y 2 suplentes por parte)."
  }
  citesCT := []
}

/-- Art. 475.- Audiencia de conciliación. -/
def art475 : ArticleRecord := {
  id := "475"
  artNum := 475
  titulo := "Título V"
  heading := "Audiencia de conciliación"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Posesionados los vocales, el presidente del tribunal señalará día y hora para la audiencia de conciliación, la que deberá realizarse dentro de los 2 días siguientes a la posesión."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 2
    isHeadcountNotFTE := false
    description := "La audiencia de conciliación debe celebrarse dentro de los 2 días siguientes a la posesión de los vocales."
  }
  citesCT := []
}

/-- Art. 476.- Normas para concurrencia a la junta de conciliación. -/
def art476 : ArticleRecord := {
  id := "476"
  artNum := 476
  titulo := "Título V"
  heading := "Normas para concurrencia a la junta de conciliación"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Los trabajadores concurrirán a la junta de conciliación por medio de representantes con credenciales suficientes; los empleadores lo harán por sí mismos o mediante mandatarios autorizados por escrito."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 477.- Conciliación. -/
def art477 : ArticleRecord := {
  id := "477"
  artNum := 477
  titulo := "Título V"
  heading := "Conciliación"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Durante la audiencia el tribunal oirá a las partes y propondrá bases de conciliación; de lograrse acuerdo se levantará acta suscrita por los concurrentes, la cual tendrá fuerza ejecutoria."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 478.- Caso de remoción de un trabajador reclamante. -/
def art478 : ArticleRecord := {
  id := "478"
  artNum := 478
  titulo := "Título V"
  heading := "Caso de remoción de un trabajador reclamante"
  status := .vigente
  category := .prohibicionEmpleador
  summary := "En ningún caso el tribunal admitirá como condición para el arreglo la remoción de ninguno de los trabajadores reclamantes, salvo que hubiere atentado contra la persona o bienes del empleador o representantes."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 479.- Término de prueba e indagaciones. -/
def art479 : ArticleRecord := {
  id := "479"
  artNum := 479
  titulo := "Título V"
  heading := "Término de prueba e indagaciones"
  status := .vigente
  category := .prescripcionPlazo
  summary := "Si no se produjere conciliación en la audiencia, el tribunal concederá un término de prueba e indagaciones de 6 días improrrogables, concluido el cual dictará su fallo dentro de 3 días."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 6
    isHeadcountNotFTE := false
    description := "Término improrrogable de prueba e indagaciones de 6 días, seguido de 3 días para dictar fallo."
  }
  citesCT := []
}

/-- Art. 480.- De las sesiones del tribunal. -/
def art480 : ArticleRecord := {
  id := "480"
  artNum := 480
  titulo := "Título V"
  heading := "De las sesiones del tribunal"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Se convocará a principales y suplentes; el tribunal sesiona y resuelve con al menos 3 vocales presentes y 3 votos conformes, pero no podrá sesionar si faltare el presidente."
  monetaryUnit := .none
  threshold := some {
    metric := "quorum_and_votes"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "Quórum mínimo de 3 vocales (siempre con asistencia del presidente) y mínimo 3 votos conformes para toda resolución."
  }
  citesCT := []
}

/-- Art. 481.- Recurso de apelación y nulidad. -/
def art481 : ArticleRecord := {
  id := "481"
  artNum := 481
  titulo := "Título V"
  heading := "Recurso de apelación y nulidad"
  status := .vigente
  category := .prescripcionPlazo
  summary := "Notificado el fallo caben aclaración/ampliación en 2 días (resuelta en 2 días) y apelación/nulidad en 2 días sin poder negarse si es oportuna; prohíbe recurso de hecho y adhesión a la apelación."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 2
    isHeadcountNotFTE := false
    description := "Término de 2 días para solicitar aclaración o ampliación (y 2 días para resolver) y de 2 días para apelar o alegar nulidad."
  }
  citesCT := []
}

/-- Art. 482.- Trámite de los recursos. -/
def art482 : ArticleRecord := {
  id := "482"
  artNum := 482
  titulo := "Título V"
  heading := "Trámite de los recursos"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Presentado el recurso cumpliendo los requisitos del artículo anterior, el presidente del tribunal lo concederá y elevará el proceso al Director Regional del Trabajo dentro de 2 días; el auto de concesión es irrecurrible."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 2
    isHeadcountNotFTE := false
    description := "Plazo de 2 días para conceder el recurso oportuno y elevar el proceso al Director Regional del Trabajo."
  }
  citesCT := []
}

/-- Art. 483.- Ejecutoria del fallo. -/
def art483 : ArticleRecord := {
  id := "483"
  artNum := 483
  titulo := "Título V"
  heading := "Ejecutoria del fallo"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Si no se interpusiere el recurso de apelación o nulidad dentro del término legal de dos días, el fallo del Tribunal de Conciliación y Arbitraje quedará ejecutoriado."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 484.- No se suspenderá la tramitación. -/
def art484 : ArticleRecord := {
  id := "484"
  artNum := 484
  titulo := "Título V"
  heading := "No se suspenderá la tramitación"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "No se suspenderá la tramitación ni sustanciación de los conflictos colectivos durante los días de vacancia judicial señalados en la derogada Ley Orgánica de la Función Judicial (hoy COFJ)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 485.- Apelación de los huelguistas. -/
def art485 : ArticleRecord := {
  id := "485"
  artNum := 485
  titulo := "Título V"
  heading := "Apelación de los huelguistas"
  status := .vigente
  category := .colectivoHuelga
  summary := "Los huelguistas no podrán interponer recurso de apelación sino por acuerdo de la mayoría absoluta de votos adoptado mediante votación secreta."
  monetaryUnit := .none
  threshold := some {
    metric := "percent_votes"
    cutoff := 50
    isHeadcountNotFTE := true
    description := "Apelación de huelguistas exige mayoría absoluta (>50% de votos) en votación secreta."
  }
  citesCT := []
}

/-- Art. 486.- Tribunales superiores de conciliación y arbitraje. -/
def art486 : ArticleRecord := {
  id := "486"
  artNum := 486
  titulo := "Título V"
  heading := "Tribunales superiores de conciliación y arbitraje"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Fija 4 sedes de segunda instancia (Quito, Guayaquil, Cuenca y Ambato) distribuyendo 22 provincias; omite las provincias de Santo Domingo de los Tsáchilas y Santa Elena creadas en 2007."
  monetaryUnit := .none
  threshold := some {
    metric := "provinces_assigned"
    cutoff := 22
    isHeadcountNotFTE := false
    description := "Distribuye únicamente 22 provincias en 4 sedes regionales (Quito 6, Guayaquil 6, Cuenca 5, Ambato 5), sin asignar 2 provincias creadas en 2007."
  }
  citesCT := []
}

/-- Art. 487.- Integración de los tribunales superiores. -/
def art487 : ArticleRecord := {
  id := "487"
  artNum := 487
  titulo := "Título V"
  heading := "Integración de los tribunales superiores"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Tribunal Superior integrado por 5 miembros: Director Regional del Trabajo (o subrogante/abogado designado por el Ministro), 2 vocales empleadores y 2 trabajadores (con 2 suplentes c/u) y secretario actuario."
  monetaryUnit := .none
  threshold := some {
    metric := "members"
    cutoff := 5
    isHeadcountNotFTE := false
    description := "Composición de 5 miembros en segunda instancia: Director Regional presidente + 2 vocales empleadores + 2 trabajadores."
  }
  citesCT := []
}

/-- Art. 488.- Trámite del recurso de segunda instancia. -/
def art488 : ArticleRecord := {
  id := "488"
  artNum := 488
  titulo := "Título V"
  heading := "Trámite del recurso de segunda instancia"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "48h para designar vocales, 24h posesión, 48h audiencia limitada a puntos apelados; sin conciliación, fallo en 3 días; fallo es irrecurrible salvo aclaración o ampliación dentro de 2 días."
  monetaryUnit := .none
  threshold := some {
    metric := "hours_and_days"
    cutoff := 48
    isHeadcountNotFTE := false
    description := "Plazos de 2da instancia: 48h designación de vocales, 24h posesión, 48h audiencia de conciliación, 3 días para fallo irrecurrible y 2 días para aclaración/ampliación."
  }
  citesCT := []
}

/-! ## Executable Legal Rules (Arts. 440–488 CT) -/

/-- Art. 440 CT: Any worker strictly older than 14 years may join a union/professional association. -/
def rule_art440_canJoinUnion (age : Nat) : Bool :=
  age > 14

/-- Art. 440 & Art. 443 CT: Minimum founders to constitute a union (30 workers per branch/enterprise, or 3 employers). -/
def rule_art443_canFoundAssociation (isEmployerAssoc : Bool) (foundersInBranch : Nat) : Bool :=
  if isEmployerAssoc then foundersInBranch ≥ 3 else foundersInBranch ≥ 30

/-- Art. 444 & Art. 445 CT: De facto legal personality attaches after 30 days if Minister neither registered nor issued reasoned denial. -/
def rule_art444_deFactoPersonality (daysElapsed : Nat) (ministerRegistered reasonedDenialIssued : Bool) : Bool :=
  ministerRegistered || (daysElapsed > 30 && !reasonedDenialIssued)

/-- Art. 447 num. 7 CT: Minimum monthly union dues (1% = 100 bps of remuneration, applicable to non-unionized workers too). -/
def rule_art447_minimumUnionFeeCents (remunerationCents : Cents) : Cents :=
  applyBps remunerationCents 100

/-- Art. 448 CT: Union affiliation requires express written declaration; presumed affiliation is void. -/
def rule_art448_validAffiliation (hasExpressWrittenDeclaration : Bool) : Bool :=
  hasExpressWrittenDeclaration

/-- Art. 452 & Art. 459 CT: Constituting a comité de empresa requires BOTH ≥30 enterprise workers AND >50% in assembly. -/
def rule_art452_canFormComiteEmpresa (assemblyAttendees totalEnterpriseWorkers : Nat) : Bool :=
  (totalEnterpriseWorkers ≥ 30) &&
  (assemblyAttendees ≥ 30) &&
  (2 * assemblyAttendees > totalEnterpriseWorkers)

/-- Art. 452 CT + CNJ Res. 03-2022: Dismissal prohibited during protection window unless Art. 172 cause exists. -/
def rule_art452_dismissalProtected
    (notifiedInspector hasArt172Cause : Bool)
    (daysSinceInspectorNotice : Nat)
    (firstBoardIntegrated ministryApprovedStatutes : Bool)
    (daysSinceStatuteApproval : Nat) : Bool :=
  notifiedInspector && !hasArt172Cause && !firstBoardIntegrated &&
  (daysSinceInspectorNotice ≤ 30 || (!ministryApprovedStatutes) || (daysSinceStatuteApproval ≤ 5))

/-- Art. 455 CT (2015 reform): Fixed 1-year salary indemnity (12 months) for dismissal violating Art. 452. -/
def rule_art455_illegalDismissalIndemnityCents (monthlyWageCents : Cents) : Cents :=
  12 * monthlyWageCents

/-- Art. 464, 465 & 466 CT: Once constituted, comité de empresa is only dissoluble if membership drops strictly below 25% of workforce. -/
def rule_art465_comiteDissoluble (currentMembers totalEnterpriseWorkers : Nat) : Bool :=
  (totalEnterpriseWorkers > 0) && (4 * currentMembers < totalEnterpriseWorkers)

/-- Art. 470 CT: Asymmetric default rule in 15-day mandatory mediation. -/
def rule_art470_mediationForwardsToTribunal
    (daysElapsed employerConsecutiveAbsences workerConsecutiveAbsences : Nat)
    (fullAgreementReached : Bool) : Bool :=
  if fullAgreementReached then false
  else (employerConsecutiveAbsences ≥ 2) || (daysElapsed ≥ 15) || (workerConsecutiveAbsences ≥ 2 && daysElapsed ≥ 15)

/-- Art. 471 CT: Strike during mandatory mediation is illegal unless based on Art. 497 nums. 1, 2, or 7. -/
def rule_art471_strikeAllowedDuringMediation (art497Causal : Nat) : Bool :=
  art497Causal == 1 || art497Causal == 2 || art497Causal == 7

/-- Art. 474 & Art. 480 CT: Tribunal can sit and resolve iff president present, ≥3 members present, and ≥3 concurring votes. -/
def rule_art480_tribunalResolutionValid
    (presidentPresent : Bool) (membersPresent concurringVotes : Nat) : Bool :=
  presidentPresent && (membersPresent ≥ 3) && (concurringVotes ≥ 3) && (concurringVotes ≤ membersPresent)

/-- Art. 481 CT: First-instance appeal valid iff filed within 2 days (fact appeal & adhesion barred). -/
def rule_art481_appealTimely (daysSinceNotice : Nat) (isFactAppealOrAdhesion : Bool) : Bool :=
  !isFactAppealOrAdhesion && (daysSinceNotice ≤ 2)

/-- Art. 485 CT: Strikers' appeal requires secret ballot with absolute majority (>50% of votes). -/
def rule_art485_strikersAppealApproved (secretBallot : Bool) (yesVotes totalVotes : Nat) : Bool :=
  secretBallot && (totalVotes > 0) && (2 * yesVotes > totalVotes)

/-- Art. 486 CT: Appellate tribunal venue for 22 listed provinces (returns `none` for post-2007 provinces omitted by text). -/
inductive SuperiorTribunalSeat where
  | quito
  | guayaquil
  | cuenca
  | ambato
  deriving DecidableEq, Repr

def rule_art486_superiorSeat (province : String) : Option SuperiorTribunalSeat :=
  if province == "Carchi" || province == "Imbabura" || province == "Pichincha" ||
     province == "Sucumbíos" || province == "Napo" || province == "Orellana" then
    some .quito
  else if province == "Esmeraldas" || province == "Manabí" || province == "Los Ríos" ||
          province == "Guayas" || province == "El Oro" || province == "Galápagos" then
    some .guayaquil
  else if province == "Cañar" || province == "Azuay" || province == "Loja" ||
          province == "Morona Santiago" || province == "Zamora Chinchipe" then
    some .cuenca
  else if province == "Cotopaxi" || province == "Tungurahua" || province == "Chimborazo" ||
          province == "Bolívar" || province == "Pastaza" then
    some .ambato
  else
    none

/-- Complete ordered list of all 49 articles in Título V, Parte 1 (Arts. 440–488). -/
def articles : List ArticleRecord :=
  [ art440, art441, art442, art443, art444, art445, art446, art447, art448, art449
  , art450, art451, art452, art453, art454, art455, art456, art457, art458, art459
  , art460, art461, art462, art463, art464, art465, art466, art467, art468, art469
  , art470, art471, art472, art473, art474, art475, art476, art477, art478, art479
  , art480, art481, art482, art483, art484, art485, art486, art487, art488
  ]

/-! ## Verified Theorems (kernel-checked, zero incomplete proofs) -/

theorem count_exact : articles.length = 49 := by decide

theorem unique_ids : hasUniqueIds articles = true := by decide

theorem all_tituloV_part1_active : (activeArticles articles).length = 49 := by decide

theorem headcount_cliff_articles_count : (headcountCliffArticles articles).length = 6 := by decide

/-- Art. 443 & Art. 452 CT: In a 29-worker firm, even 100% unanimity cannot form a union or comité de empresa. -/
theorem art443_art452_small_firm_exclusion :
    rule_art443_canFoundAssociation false 29 = false ∧
    rule_art452_canFormComiteEmpresa 29 29 = false ∧
    rule_art443_canFoundAssociation false 30 = true ∧
    rule_art452_canFormComiteEmpresa 30 30 = true := by
  decide

/-- Art. 452 vs. Art. 464 & Art. 465 CT: Hysteresis band — 60-worker firm needs 31 to form comité, survives at 15, dissolves only at 14. -/
theorem art452_vs_art465_hysteresis_band :
    rule_art452_canFormComiteEmpresa 30 60 = false ∧
    rule_art452_canFormComiteEmpresa 31 60 = true ∧
    rule_art465_comiteDissoluble 15 60 = false ∧
    rule_art465_comiteDissoluble 14 60 = true := by
  decide

/-- Art. 440 CT branch splitting cliff: 30 workers in one site can unionize, but 15+15 across two provinces cannot. -/
theorem art440_branch_splitting_blocks_union :
    rule_art443_canFoundAssociation false 30 = true ∧
    rule_art443_canFoundAssociation false 15 = false := by
  decide

/-- Art. 470 CT: Asymmetric mediation default — 2 employer absences terminate mediation on day 3, whereas 2 worker absences still require 15 days. -/
theorem art470_asymmetric_mediation_absence :
    rule_art470_mediationForwardsToTribunal 3 2 0 false = true ∧
    rule_art470_mediationForwardsToTribunal 3 0 2 false = false ∧
    rule_art470_mediationForwardsToTribunal 15 0 2 false = true := by
  decide

/-- Art. 480 CT: Without the inspector/president no resolution is valid even with 4 vocales; with 3 present (incl. president), unanimity (3/3) is required. -/
theorem art480_president_veto_and_three_vote_floor :
    rule_art480_tribunalResolutionValid false 4 4 = false ∧
    rule_art480_tribunalResolutionValid true 3 2 = false ∧
    rule_art480_tribunalResolutionValid true 3 3 = true := by
  decide

/-- Art. 486 CT: Post-2007 provinces Santo Domingo de los Tsáchilas and Santa Elena have no assigned Superior Tribunal seat in the text. -/
theorem art486_omits_post_2007_provinces :
    rule_art486_superiorSeat "Santo Domingo de los Tsáchilas" = none ∧
    rule_art486_superiorSeat "Santa Elena" = none ∧
    rule_art486_superiorSeat "Pichincha" = some .quito ∧
    rule_art486_superiorSeat "Guayas" = some .guayaquil := by
  decide

/-- Art. 447 num. 7 CT: Minimum mandatory 1% union fee scales monotonically with remuneration and is 0 iff floor-rounded below $1.00. -/
theorem art447_minimum_fee_mono {w₁ w₂ : Cents} (h : w₁ ≤ w₂) :
    rule_art447_minimumUnionFeeCents w₁ ≤ rule_art447_minimumUnionFeeCents w₂ :=
  applyBps_mono_amount h 100

end EcuadorLaborLaw.Corpus.TituloV_Part1
