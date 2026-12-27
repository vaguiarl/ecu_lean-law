import EcuadorLaborLaw.Corpus.Schema

/-!
# Código del Trabajo — Título V (Parte 2): Huelga, Paro y Tribunales de Conciliación y Arbitraje (Arts. 489–537)

Line-by-line formalization of Articles 489 through 537 of Ecuador's *Código del Trabajo*
(Codificación No. 2005-017, updated through Suplemento del Registro Oficial No. 286, 18-V-2026).
Covers enforcement of collective awards and settlement acts (Arts. 489–496), strikes and
solidarity strikes (Arts. 497–516), Conciliation and Arbitration Tribunal powers, fees, and
administration (Arts. 517–524), and employer lockouts (*paro*, Arts. 525–537).
Pure law: zero exogenous economic models.
-/

namespace EcuadorLaborLaw.Corpus.TituloV_Part2

/-- Art. 489.- Efectos de los fallos ejecutoriados. -/
def art489 : ArticleRecord := {
  id := "489"
  artNum := 489
  titulo := "Título V"
  heading := "Efectos de los fallos ejecutoriados"
  status := .vigente
  category := .colectivoHuelga
  summary := "Las condiciones laborales de fallos ejecutoriados en conflictos colectivos y actas de los arts. 469 y 502 tienen el mismo efecto, generalmente obligatorio, que los contratos colectivos de trabajo."
  monetaryUnit := .none
  threshold := none
  citesCT := ["469", "502"]
}

/-- Art. 490.- Omisión de formalidades legales. -/
def art490 : ArticleRecord := {
  id := "490"
  artNum := 490
  titulo := "Título V"
  heading := "Omisión de formalidades legales"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "En ningún caso se sacrificará la justicia a la sola omisión de formalidades legales."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 491.- Atribuciones del Ministerio de Trabajo y Empleo (sustituido por COGEP, R.O. 506-S, 22-V-2015). -/
def art491 : ArticleRecord := {
  id := "491"
  artNum := 491
  titulo := "Título V"
  heading := "Atribuciones del Ministerio de Trabajo y Empleo"
  status := .reformado "COGEP Disp. Ref. 6ta num. 3 (R.O. 506-S, 22-V-2015)"
  category := .procedimientoAutoridad
  summary := "El Ministerio de Trabajo, por intermedio de los presidentes de tribunales de primera instancia, hace cumplir fallos y actas colectivas; rige el COGEP en lo aplicable."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 492.- Sanciones por incumplimiento del fallo. -/
def art492 : ArticleRecord := {
  id := "492"
  artNum := 492
  titulo := "Título V"
  heading := "Sanciones por incumplimiento del fallo"
  status := .vigente
  category := .sancionMulta
  summary := "En obligaciones de hacer o no hacer, el Ministerio de Trabajo impondrá al empleador incumplidor multa concordante con el art. 628 según gravedad, importancia económica y afectados, subsistiendo la obligación."
  monetaryUnit := .none
  threshold := none
  citesCT := ["628"]
}

/-- Art. 493.- Ejecución del convenio o del fallo. -/
def art493 : ArticleRecord := {
  id := "493"
  artNum := 493
  titulo := "Título V"
  heading := "Ejecución del convenio o del fallo"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Si para ejecutar un acta de conciliación o fallo colectivo se embargan bienes ya embargados en juicio no laboral (salvo alimentos legales), se cancela el embargo anterior y ese acreedor queda como tercerista."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 494.- Sanción al registrador de la propiedad. -/
def art494 : ArticleRecord := {
  id := "494"
  artNum := 494
  titulo := "Título V"
  heading := "Sanción al registrador de la propiedad"
  status := .vigente
  category := .sancionMulta
  summary := "El registrador de la propiedad que no cancele la inscripción del embargo anterior sobre inmuebles ni inscriba el embargo ordenado por el funcionario del trabajo será destituido."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 495.- Derechos de los trabajadores para intervenir en el remate. -/
def art495 : ArticleRecord := {
  id := "495"
  artNum := 495
  titulo := "Título V"
  heading := "Derechos de los trabajadores para intervenir en el remate"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Trabajadores pueden hacer postura en el remate e imputarla a su crédito sin consignar el 10%; si el avalúo excede el crédito, consignarán el 10% de lo que la oferta excediere al crédito."
  monetaryUnit := .none
  threshold := some {
    metric := "bps"
    cutoff := 1000
    isHeadcountNotFTE := false
    description := "Consignación del 10% (1000 bps) exonerada hasta cubrir el crédito; exigible solo sobre el exceso de la oferta si el avalúo supera el crédito"
  }
  citesCT := []
}

/-- Art. 496.- No se suspenderá la ejecución de una sentencia o de una transacción. -/
def art496 : ArticleRecord := {
  id := "496"
  artNum := 496
  titulo := "Título V"
  heading := "No se suspenderá la ejecución de una sentencia o de una transacción"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "No se suspenderá la ejecución de sentencia o acta transaccional colectiva salvo pago en efectivo o cheque certificado; la quiebra o concurso civil no suspende ni acumula el trámite laboral."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 497.- Casos en que puede declararse la huelga. -/
def art497 : ArticleRecord := {
  id := "497"
  artNum := 497
  titulo := "Título V"
  heading := "Casos en que puede declararse la huelga"
  status := .reformado "Ley Orgánica para la Justicia Laboral Art. 51 (R.O. 483-3S, 20-IV-2015): reforma num. 2 sobre excepción por actos violentos"
  category := .colectivoHuelga
  summary := "7 causales de huelga: sin/negativa respuesta, despido tras notificar (salvo violencia), falta/inacción tribunal (3 días), no conciliación, sin fallo, 2 faltas en mediación o desmantelamiento."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "Tribunal no funciona dentro de 3 días posteriores a su organización (num. 3); 2 reuniones consecutivas de mediación con 2 días hábiles intermedios (num. 6)"
  }
  citesCT := ["472", "479", "488"]
}

/-- Art. 498.- Declaratoria de huelga. -/
def art498 : ArticleRecord := {
  id := "498"
  artNum := 498
  titulo := "Título V"
  heading := "Declaratoria de huelga"
  status := .vigente
  category := .colectivoHuelga
  summary := "La huelga no podrá declararse sino por el comité de empresa, donde lo hubiere, o por la mitad más uno de los trabajadores de la empresa o fábrica."
  monetaryUnit := .none
  threshold := some {
    metric := "headcount_majority"
    cutoff := 50
    isHeadcountNotFTE := true
    description := "Declaratoria por comité de empresa o por la mitad más uno (>50%) de trabajadores contados por cabezas"
  }
  citesCT := []
}

/-- Art. 499.- Providencias de seguridad. -/
def art499 : ArticleRecord := {
  id := "499"
  artNum := 499
  titulo := "Título V"
  heading := "Providencias de seguridad"
  status := .vigente
  category := .colectivoHuelga
  summary := "Declarada la huelga, la policía cuida el orden y prohíbe el ingreso de agitadores o rompehuelgas; el inspector levanta acta inventario conjunta al inicio y acta de entrega-recepción al concluir."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 500.- Permanencia en fábricas y talleres. -/
def art500 : ArticleRecord := {
  id := "500"
  artNum := 500
  titulo := "Título V"
  heading := "Permanencia en fábricas y talleres"
  status := .vigente
  category := .colectivoHuelga
  summary := "Los huelguistas podrán permanecer en las fábricas, talleres de la empresa o lugares de trabajo, vigilados por la policía."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 501.- Prohibición de emplear trabajadores sustitutos. -/
def art501 : ArticleRecord := {
  id := "501"
  artNum := 501
  titulo := "Título V"
  heading := "Prohibición de emplear trabajadores sustitutos"
  status := .vigente
  category := .prohibicionEmpleador
  summary := "Durante la huelga, el trabajo no podrá reanudarse por medio de trabajadores sustitutos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 502.- Terminación de la huelga. -/
def art502 : ArticleRecord := {
  id := "502"
  artNum := 502
  titulo := "Título V"
  heading := "Terminación de la huelga"
  status := .vigente
  category := .colectivoHuelga
  summary := "La huelga termina: 1) por arreglo directo; 2) por acuerdo mediante el Tribunal de Conciliación y Arbitraje; 3) por arbitramento elegido por las partes; o 4) por fallo ejecutoriado."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 503.- Retorno al trabajo. -/
def art503 : ArticleRecord := {
  id := "503"
  artNum := 503
  titulo := "Título V"
  heading := "Retorno al trabajo"
  status := .vigente
  category := .colectivoHuelga
  summary := "Terminada la huelga vuelven a sus puestos todos los trabajadores salvo huelga ilícita, con garantía de estabilidad por 1 año (salvo causales del art. 172), incorporada de pleno derecho."
  monetaryUnit := .none
  threshold := some {
    metric := "years"
    cutoff := 1
    isHeadcountNotFTE := false
    description := "Garantía de permanencia laboral por 1 año tras huelga lícita, salvo causales de visto bueno del Art. 172 CT"
  }
  citesCT := ["172"]
}

/-- Art. 504.- Remuneración durante los días de huelga. -/
def art504 : ArticleRecord := {
  id := "504"
  artNum := 504
  titulo := "Título V"
  heading := "Remuneración durante los días de huelga"
  status := .vigente
  category := .colectivoHuelga
  summary := "Los huelguistas cobran remuneración durante la huelga salvo resolución unánime del tribunal, rechazo total del pliego, huelga fuera del art. 497 o continuación tras fallo ejecutoriado (sin garantía del art. 503)."
  monetaryUnit := .none
  threshold := none
  citesCT := ["497", "503"]
}

/-- Art. 505.- Huelga solidaria. -/
def art505 : ArticleRecord := {
  id := "505"
  artNum := 505
  titulo := "Título V"
  heading := "Huelga solidaria"
  status := .vigente
  category := .colectivoHuelga
  summary := "Reconoce la huelga solidaria con huelgas lícitas de otras empresas; rigen los arts. 499, 500 y 501, pero el empleador no está obligado a pagar remuneración por esos días."
  monetaryUnit := .none
  threshold := none
  citesCT := ["499", "500", "501"]
}

/-- Art. 506.- Tramitación de la huelga solidaria. -/
def art506 : ArticleRecord := {
  id := "506"
  artNum := 506
  titulo := "Título V"
  heading := "Tramitación de la huelga solidaria"
  status := .vigente
  category := .colectivoHuelga
  summary := "Huelga solidaria declarada conforme al art. 498; inspector notifica en 24h; suspensión procede 3 días después de notificar y dura máximo 3 días hábiles consecutivos; no reingreso habilita visto bueno."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "Notificación al empleador en 24h; espera mínima de 3 días tras notificar; duración máxima de 3 días hábiles consecutivos"
  }
  citesCT := ["498"]
}

/-- Art. 507.- Calificación de huelga solidaria ilícita. -/
def art507 : ArticleRecord := {
  id := "507"
  artNum := 507
  titulo := "Título V"
  heading := "Calificación de huelga solidaria ilícita"
  status := .vigente
  category := .colectivoHuelga
  summary := "La huelga solidaria será calificada como ilícita en los casos señalados en el inciso segundo del artículo 513 de este Código."
  monetaryUnit := .none
  threshold := none
  citesCT := ["513"]
}

/-- Art. 508.- Declaratoria de huelga solidaria. -/
def art508 : ArticleRecord := {
  id := "508"
  artNum := 508
  titulo := "Título V"
  heading := "Declaratoria de huelga solidaria"
  status := .vigente
  category := .colectivoHuelga
  summary := "En las instituciones del sector público y empresas que prestan servicios públicos determinadas en el art. 514, la huelga solidaria se declarará conforme a este Capítulo y al art. 514."
  monetaryUnit := .none
  threshold := none
  citesCT := ["514"]
}

/-- Art. 509.- Excepción a la garantía de estabilidad. -/
def art509 : ArticleRecord := {
  id := "509"
  artNum := 509
  titulo := "Título V"
  heading := "Excepción a la garantía de estabilidad"
  status := .vigente
  category := .colectivoHuelga
  summary := "Los huelguistas solidarios no gozarán de la garantía de estabilidad prevista en el artículo 503 de este Código."
  monetaryUnit := .none
  threshold := none
  citesCT := ["503"]
}

/-- Art. 510.- Responsabilidad por actos de violencia. -/
def art510 : ArticleRecord := {
  id := "510"
  artNum := 510
  titulo := "Título V"
  heading := "Responsabilidad por actos de violencia"
  status := .vigente
  category := .sancionMulta
  summary := "Los actos violentos contra las personas o propiedades harán civil y penalmente responsables a sus autores, cómplices y encubridores."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 511.- Suspensión del contrato de trabajo. -/
def art511 : ArticleRecord := {
  id := "511"
  artNum := 511
  titulo := "Título V"
  heading := "Suspensión del contrato de trabajo"
  status := .vigente
  category := .colectivoHuelga
  summary := "La huelga sólo suspende el contrato de trabajo por todo el tiempo que ella dure, sin terminar ni extinguir los derechos y obligaciones provenientes del mismo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 512.- Representación de los trabajadores. -/
def art512 : ArticleRecord := {
  id := "512"
  artNum := 512
  titulo := "Título V"
  heading := "Representación de los trabajadores"
  status := .vigente
  category := .colectivoHuelga
  summary := "Representa a los trabajadores el comité de empresa y, si no lo hubiere, un comité especial constituido con igual número y porcentaje de trabajadores que el comité de empresa."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 513.- Declaratoria de huelga ilícita. -/
def art513 : ArticleRecord := {
  id := "513"
  artNum := 513
  titulo := "Título V"
  heading := "Declaratoria de huelga ilícita"
  status := .vigente
  category := .colectivoHuelga
  summary := "La huelga se considerará ilícita sólo cuando los huelguistas ejecuten actos violentos contra las personas o causen perjuicios de consideración a las propiedades; faculta despedir a los huelguistas."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 514.- Declaración de huelga en instituciones y empresas de interés social o público. -/
def art514 : ArticleRecord := {
  id := "514"
  artNum := 514
  titulo := "Título V"
  heading := "Declaración de huelga en las instituciones y empresas que prestan servicios de interés social o público"
  status := .reformado "CRE 2008 Disp. Derogatoria (R.O. 449, 20-X-2008): sustituye CPE 1998 Art. 118 por CRE Art. 225 y Art. 326 num. 15 prohíbe paralización de servicios públicos esenciales"
  category := .colectivoHuelga
  summary := "En sector público y servicios esenciales o de cuidado permanente (electricidad, agua, combustibles, bancos, transporte, alimentos, salud, agropecuario), sólo suspenden labores 20 días tras notificar al empleador."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 20
    isHeadcountNotFTE := false
    description := "Espera obligatoria de 20 días desde la notificación al empleador de la declaratoria de huelga en servicios de interés social o público"
  }
  citesCT := []
}

/-- Art. 515.- Servicios mínimos. -/
def art515 : ArticleRecord := {
  id := "515"
  artNum := 515
  titulo := "Título V"
  heading := "Servicios mínimos"
  status := .vigente
  category := .colectivoHuelga
  summary := "Dentro de 48h de la notificación del art. 514 se convienen servicios mínimos con al menos 20% del plantel; en cosecha y productos perecibles cabe contratar sustitutos si los trabajadores se niegan."
  monetaryUnit := .none
  threshold := some {
    metric := "percent_headcount"
    cutoff := 20
    isHeadcountNotFTE := true
    description := "Acuerdo en 48 horas; permanencia mínima no inferior al 20% del plantel de trabajadores contados por cabezas"
  }
  citesCT := ["514"]
}

/-- Art. 516.- Efectos de la inobservancia. -/
def art516 : ArticleRecord := {
  id := "516"
  artNum := 516
  titulo := "Título V"
  heading := "Efectos de la inobservancia"
  status := .vigente
  category := .sancionMulta
  summary := "Ante inobservancia de los arts. 514 y 515, la autoridad puede ordenar entrega de locales y reinicio con sustitutos; trabajadores pierden salario por días no laborados, incurren en art. 172 y responden civilmente."
  monetaryUnit := .none
  threshold := none
  citesCT := ["514", "515", "172"]
}

/-- Art. 517.- Atribuciones de los Presidentes de los Tribunales de Conciliación y Arbitraje. -/
def art517 : ArticleRecord := {
  id := "517"
  artNum := 517
  titulo := "Título V"
  heading := "Atribuciones de los Presidentes de los Tribunales de Conciliación y Arbitraje"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Los presidentes de los Tribunales de Conciliación y Arbitraje dictan providencias de sustanciación y practican actos procesales (salvo confesión, inspección judicial y exhibición de documentos) con apoyo policial."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 518.- Requisitos para desempeñar la Dirección Regional del Trabajo. -/
def art518 : ArticleRecord := {
  id := "518"
  artNum := 518
  titulo := "Título V"
  heading := "Requisitos para desempeñar la Dirección Regional del Trabajo"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Para Director Regional del Trabajo se requiere gozar de derechos políticos, ser abogado y haber ejercido con notoria honradez al menos 5 años; para secretario basta ser egresado de derecho ecuatoriano."
  monetaryUnit := .none
  threshold := some {
    metric := "years"
    cutoff := 5
    isHeadcountNotFTE := false
    description := "Mínimo 5 años de ejercicio profesional de abogado con notoria honradez para Director Regional del Trabajo"
  }
  citesCT := []
}

/-- Art. 519.- Planteamiento de reclamaciones. -/
def art519 : ArticleRecord := {
  id := "519"
  artNum := 519
  titulo := "Título V"
  heading := "Planteamiento de reclamaciones"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Planteadas reclamaciones que puedan originar pliego de peticiones, el Director Regional o inspectores del trabajo pueden ordenar comparecencia inmediata para conciliar, con apoyo de alguaciles y policía."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 520.- Comparecencia de cualquier persona. -/
def art520 : ArticleRecord := {
  id := "520"
  artNum := 520
  titulo := "Título V"
  heading := "Comparecencia de cualquier persona"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Los tribunales pueden ordenar comparecencia, exhibición o suministro de datos a terceros e imponer multa del art. 628 (escala de inspector en 1ra instancia y de Director Regional en 2da) con fuerza pública."
  monetaryUnit := .none
  threshold := none
  citesCT := ["628"]
}

/-- Art. 521.- Decisiones sobre fallos contradictorios. -/
def art521 : ArticleRecord := {
  id := "521"
  artNum := 521
  titulo := "Título V"
  heading := "Decisiones sobre fallos contradictorios"
  status := .reformado "CRE 2008 Arts. 120 y Título IV/IX (R.O. 449, 20-X-2008): Asamblea Nacional reemplaza Congreso Nacional y Corte Nacional de Justicia reemplaza Corte Suprema"
  category := .procedimientoAutoridad
  summary := "Fallos contradictorios se someten al Ministro de Trabajo, quien integra comisión (delegado CSJ/CNJ, asesor jurídico y profesor universitario vía CONESUP) para remitir conclusiones al Legislativo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 522.- Regulación de honorarios. -/
def art522 : ArticleRecord := {
  id := "522"
  artNum := 522
  titulo := "Título V"
  heading := "Regulación de honorarios"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Director Regional (1ra instancia) o Subsecretario (2da) regula honorarios de vocales, secretarios y peritos con criterio favorable al trabajador; apelación en 2 días ante Subsecretario, quien falla en 2 días."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 2
    isHeadcountNotFTE := false
    description := "Término de 2 días para apelar regulación de honorarios de 1ra instancia y 2 días para resolver la apelación"
  }
  citesCT := []
}

/-- Art. 523.- Caso de delito de concusión. -/
def art523 : ArticleRecord := {
  id := "523"
  artNum := 523
  titulo := "Título V"
  heading := "Caso de delito de concusión"
  status := .vigente
  category := .sancionMulta
  summary := "La percepción por miembros de tribunales, secretarios o peritos de cualquier emolumento no fijado conforme al art. 522 constituye delito de concusión; el Ministro debe denunciarlo y las partes pueden acusar."
  monetaryUnit := .none
  threshold := none
  citesCT := ["522"]
}

/-- Art. 524.- Fondos del Consejo Nacional de la Niñez y la Adolescencia. -/
def art524 : ArticleRecord := {
  id := "524"
  artNum := 524
  titulo := "Título V"
  heading := "Fondos del Consejo Nacional de la Niñez y la Adolescencia"
  status := .vigente
  category := .sancionMulta
  summary := "El valor de las multas recaudadas en virtud de la aplicación de estas disposiciones incrementará los fondos del Consejo Nacional de la Niñez y la Adolescencia."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 525.- Concepto de paro. -/
def art525 : ArticleRecord := {
  id := "525"
  artNum := 525
  titulo := "Título V"
  heading := "Concepto de paro"
  status := .vigente
  category := .definicion
  summary := "Paro es la suspensión del trabajo acordada por un empleador o empleadores coligados."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 526.- Autorización para el paro. -/
def art526 : ArticleRecord := {
  id := "526"
  artNum := 526
  titulo := "Título V"
  heading := "Autorización para el paro"
  status := .vigente
  category := .colectivoHuelga
  summary := "El empleador o grupo de empleadores que pretenda suspender el trabajo debe comunicarlo por escrito al inspector del trabajo expresando sus motivos y solicitar autorización previa para el paro."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 527.- Designación de comité especial. -/
def art527 : ArticleRecord := {
  id := "527"
  artNum := 527
  titulo := "Título V"
  heading := "Designación de comité especial"
  status := .vigente
  category := .colectivoHuelga
  summary := "Dentro de 24 horas de recibida la comunicación del paro, el inspector del trabajo prevendrá a los trabajadores la obligación de designar un comité especial si no existe comité de empresa."
  monetaryUnit := .none
  threshold := some {
    metric := "hours"
    cutoff := 24
    isHeadcountNotFTE := false
    description := "Plazo de 24 horas para que el inspector prevenga a los trabajadores designar comité especial"
  }
  citesCT := []
}

/-- Art. 528.- Plazo para contestar. -/
def art528 : ArticleRecord := {
  id := "528"
  artNum := 528
  titulo := "Título V"
  heading := "Plazo para contestar"
  status := .vigente
  category := .prescripcionPlazo
  summary := "Notificados los trabajadores con la solicitud de paro, tendrán tres días para contestar."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "Plazo de 3 días para que los trabajadores contesten la solicitud de paro patronal"
  }
  citesCT := []
}

/-- Art. 529.- Formación del Tribunal de Conciliación y Arbitraje. -/
def art529 : ArticleRecord := {
  id := "529"
  artNum := 529
  titulo := "Título V"
  heading := "Formación del Tribunal de Conciliación y Arbitraje"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "La autoridad que reciba la comunicación del empleador formará el Tribunal de Conciliación y Arbitraje conforme a la organización y procedimiento del parágrafo de la huelga."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 530.- Procedimiento en rebeldía. -/
def art530 : ArticleRecord := {
  id := "530"
  artNum := 530
  titulo := "Título V"
  heading := "Procedimiento en rebeldía"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Si los trabajadores no contestaren o se negaren a comparecer ante el tribunal en el trámite de paro, se procederá en rebeldía."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 531.- Casos en que el empleador puede declarar el paro. -/
def art531 : ArticleRecord := {
  id := "531"
  artNum := 531
  titulo := "Título V"
  heading := "Casos en que el empleador puede declarar el paro"
  status := .vigente
  category := .colectivoHuelga
  summary := "El empleador sólo puede declarar el paro: 1) por crisis económica general o causas especiales como único medio ante peligro de liquidación forzosa; o 2) por falta imprevisible de materia prima importada."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 532.- Duración del paro. -/
def art532 : ArticleRecord := {
  id := "532"
  artNum := 532
  titulo := "Título V"
  heading := "Duración del paro"
  status := .vigente
  category := .colectivoHuelga
  summary := "El fallo del Tribunal de Conciliación y Arbitraje determinará el tiempo que haya de durar el paro."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 533.- Efectos del paro. -/
def art533 : ArticleRecord := {
  id := "533"
  artNum := 533
  titulo := "Título V"
  heading := "Efectos del paro"
  status := .vigente
  category := .colectivoHuelga
  summary := "Durante el tiempo del paro debidamente autorizado por el tribunal, quedarán suspensos los contratos de trabajo y los trabajadores no tendrán derecho a remuneración."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 534.- Paro ilegal. -/
def art534 : ArticleRecord := {
  id := "534"
  artNum := 534
  titulo := "Título V"
  heading := "Paro ilegal"
  status := .vigente
  category := .terminacionIndemnizacion
  summary := "El paro sin autorización legal o prolongado más allá del tiempo fijado por el tribunal da derecho a cobrar remuneraciones e indemnizaciones, considerándose el caso como despido intempestivo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 535.- Reanudación parcial del trabajo. -/
def art535 : ArticleRecord := {
  id := "535"
  artNum := 535
  titulo := "Título V"
  heading := "Reanudación parcial del trabajo"
  status := .vigente
  category := .obligacionEmpleador
  summary := "Al reanudar parcialmente tras paro, el empleador debe readmitir a los mismos trabajadores avisando con 3 publicaciones o carteles con mínimo 8 días; si no vuelven en 3 días puede sustituirlos salvo justa causa."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 8
    isHeadcountNotFTE := false
    description := "Aviso mediante 3 publicaciones o carteles con al menos 8 días de anticipación; ventana de 3 primeros días de trabajo para presentarse salvo justa causa"
  }
  citesCT := []
}

/-- Art. 536.- Sanciones por paro ilegal. -/
def art536 : ArticleRecord := {
  id := "536"
  artNum := 536
  titulo := "Título V"
  heading := "Sanciones por paro ilegal"
  status := .vigente
  category := .sancionMulta
  summary := "El paro decretado fuera de los casos y requisitos legales mediante falsedades o creación exprofeso de las circunstancias hará responsables a empleadores o representantes bajo el Código Penal (hoy COIP)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 537.- Obligaciones de los empleadores. -/
def art537 : ArticleRecord := {
  id := "537"
  artNum := 537
  titulo := "Título V"
  heading := "Obligaciones de los empleadores"
  status := .vigente
  category := .obligacionEmpleador
  summary := "Las sanciones del art. 536 no eximen de: 1) reanudar las labores indebidamente suspendidas; 2) pagar remuneraciones dejadas de percibir; y 3) indemnizar por despido ilegal si el trabajador termina el contrato."
  monetaryUnit := .none
  threshold := none
  citesCT := ["536"]
}

/-! ## Executable Legal Rules (Arts. 492, 495, 497, 498, 501, 503–506, 509, 513–515, 518, 520, 522, 527–528, 531, 533–535, 537 CT) -/

/--
Art. 492 & Art. 628 CT: Fine bounds `(minCents, maxCents)` imposed by the Ministry of Labor on
an employer who disobeys a *hacer/no hacer* collective award or settlement act.
- Literal CT Art. 628: `(0, 20000)` ($0 to $200.00 frozen nominal USD).
- Mandato Constituyente No. 8 Art. 7: `(3 * sbuCents, 20 * sbuCents)` (3 to 20 SBU).
-/
def rule_art492_employerNonComplianceFineRange
    (useMandato8 : Bool) (sbuCents : Cents) : Cents × Cents :=
  if useMandato8 then
    (3 * sbuCents, 20 * sbuCents)
  else
    (0, dollars 200)

/--
Art. 495 CT: Mandatory 10% auction deposit (`Cents`) for workers bidding in collective execution.
Workers are exempt up to their credit unless the appraised value exceeds the credit, in which case
they must deposit 10% (1000 bps) of the portion of their offer exceeding the credit.
-/
def rule_art495_auctionDepositRequiredCents
    (appraisalCents workerCreditCents offerCents : Cents) : Cents :=
  if appraisalCents > workerCreditCents && offerCents > workerCreditCents then
    applyBps (offerCents - workerCreditCents) 1000
  else
    0

/-- Art. 497 CT (num. 3 & num. 6): Tribunal-inaction (>3 days) and mediation-absence (>=2 consecutive meetings with >=2 business days between them) strike triggers. -/
def rule_art497_tribunalOrMediationStrikeTrigger
    (tribunalOrgDaysElapsed : Nat) (workerVocalsAbsent : Bool)
    (employerMissedConsecutiveMeetings businessDaysBetweenMeetings : Nat)
    (workersAttendedMediation : Bool) : Bool :=
  ((tribunalOrgDaysElapsed > 3) && (!workerVocalsAbsent)) ||
  ((employerMissedConsecutiveMeetings ≥ 2) && (businessDaysBetweenMeetings ≥ 2) && workersAttendedMediation)

/-- Art. 497 num. 2 CT (2015 reform): Post-notice dismissal triggers a strike unless the dismissed worker committed violent acts against property, the employer, or their representative. -/
def rule_art497_num2_postNoticeDismissalTriggersStrike
    (dismissedAfterEmployerNotice committedViolentActs : Bool) : Bool :=
  dismissedAfterEmployerNotice && (!committedViolentActs)

/--
Art. 498 CT: Lawful strike declaration requires either an existing *comité de empresa*
or strictly more than half (*mitad más uno*, `2 * supporting > total`) of the enterprise's workers
counted by heads (`isHeadcountNotFTE := true`).
-/
def rule_art498_strikeDeclarationValid
    (hasEnterpriseCommittee committeeDeclared : Bool)
    (supportingWorkers totalWorkers : Nat) : Bool :=
  if hasEnterpriseCommittee then
    committeeDeclared
  else
    (totalWorkers > 0) && (2 * supportingWorkers > totalWorkers)

/-- Art. 503 & Art. 504 & Art. 509 CT: One-year post-strike stability guarantee eligibility. -/
def rule_art503_oneYearStabilityGranted
    (isIllicitStrike isSolidarityStrike outsideArt497 continuedAfterFinalRuling : Bool) : Bool :=
  (!isIllicitStrike) && (!isSolidarityStrike) && (!outsideArt497) && (!continuedAfterFinalRuling)

/-- Art. 504 & Art. 505 CT: Entitlement to remuneration during strike days. -/
def rule_art504_strikePayEntitled
    (isSolidarityStrike tribunalUnanimousNoPay claimTotallyRejected outsideArt497 continuedAfterFinalRuling : Bool) : Bool :=
  (!isSolidarityStrike) && (!tribunalUnanimousNoPay) && (!claimTotallyRejected) &&
  (!outsideArt497) && (!continuedAfterFinalRuling)

/-- Art. 506 CT: Solidarity strike timing legality (>= 3 days after notice to authority; 1..3 consecutive business days duration). -/
def rule_art506_solidarityStrikeTimingValid
    (daysSinceNoticeToAuthority durationBusinessDays : Nat) : Bool :=
  (daysSinceNoticeToAuthority ≥ 3) && (1 ≤ durationBusinessDays) && (durationBusinessDays ≤ 3)

/-- Art. 513 & Art. 507 CT: Strike is illicit only for violence against persons or substantial property damage. -/
def rule_art513_strikeIsIllicit
    (violentActsAgainstPersons substantialPropertyDamage : Bool) : Bool :=
  violentActsAgainstPersons || substantialPropertyDamage

/-- Art. 514 CT: Minimum 20-day waiting period after employer notification before suspending work in public-interest services. -/
def rule_art514_publicServiceWaitElapsed (daysSinceEmployerNotified : Nat) : Bool :=
  daysSinceEmployerNotified ≥ 20

/-- Art. 515 CT: Minimum-services staffing requirement (`>= 20%` of plant headcount, exact integer form `5 * assigned ≥ total`). -/
def rule_art515_minServicesMet (assignedWorkers totalPlantel : Nat) : Bool :=
  (totalPlantel > 0) && (5 * assignedWorkers ≥ totalPlantel)

/-- Art. 515 vs. Art. 501 CT: Substitute workers during a strike are strictly barred (Art. 501) except for harvest/perishable goods when workers refuse (Art. 515 para. 3). -/
def rule_art515_substitutesPermitted
    (isHarvestOrPerishableGoods workersRefused : Bool) : Bool :=
  isHarvestOrPerishableGoods && workersRefused

/-- Art. 518 CT: Eligibility to serve as Regional Director of Labor (>= 5 years honest law practice, political rights, lawyer). -/
def rule_art518_directorRegionalEligible
    (hasPoliticalRights isLawyer : Bool) (yearsHonestPractice : Nat) : Bool :=
  hasPoliticalRights && isLawyer && (yearsHonestPractice ≥ 5)

/--
Art. 520 & Art. 628 CT: Tribunal subpoena/document compulsion fine ceiling (`Cents`).
- 1st instance uses the inspector tier (literal CT: `$50`; Mandato 8: `3 * SBU`).
- 2nd instance uses the Regional Director tier (literal CT: `$200`; Mandato 8: `20 * SBU`).
-/
def rule_art520_compulsionFineCapCents
    (isSecondInstance useMandato8 : Bool) (sbuCents : Cents) : Cents :=
  if useMandato8 then
    if isSecondInstance then 20 * sbuCents else 3 * sbuCents
  else
    if isSecondInstance then dollars 200 else dollars 50

/-- Art. 522 CT: Fee-regulation appeal timely within 2 days. -/
def rule_art522_feeAppealTimely (daysSinceResolution : Nat) : Bool :=
  daysSinceResolution ≤ 2

/-- Art. 527 & Art. 528 CT: Lockout (*paro*) notice (24h) and worker answer (3 days) procedural deadlines. -/
def rule_art527_528_lockoutDeadlinesMet
    (hoursForInspectorNotice daysForWorkersAnswer : Nat) : Bool :=
  (hoursForInspectorNotice ≤ 24) && (daysForWorkersAnswer ≤ 3)

/-- Art. 531 CT: Exclusive lawful causes for employer lockout (*paro*). -/
def rule_art531_lockoutCauseValid
    (crisisThreateningForcedLiquidation unforeseenImportedRawMaterialShortage : Bool) : Bool :=
  crisisThreateningForcedLiquidation || unforeseenImportedRawMaterialShortage

/-- Art. 533 CT: Contracts and pay are validly suspended only while lockout is tribunal-authorized and within the awarded duration. -/
def rule_art533_lockoutPaySuspended
    (authorizedByTribunal : Bool) (daysElapsed authorizedDays : Nat) : Bool :=
  authorizedByTribunal && (daysElapsed ≤ authorizedDays)

/-- Art. 534 CT: Unauthorized or overstayed lockout constitutes *despido intempestivo*. -/
def rule_art534_lockoutIsUnlawfulDismissal
    (authorizedByTribunal : Bool) (daysElapsed authorizedDays : Nat) : Bool :=
  (!authorizedByTribunal) || (daysElapsed > authorizedDays)

/-- Art. 535 CT: Employer may substitute a worker upon partial resumption after a lockout only with >= 8 days advance notice and > 3 workdays of unexcused absence. -/
def rule_art535_canSubstituteOnResumption
    (advanceNoticeDays workdaysSinceResumption : Nat)
    (workerShowedUp provedJustCause : Bool) : Bool :=
  (advanceNoticeDays ≥ 8) && (workdaysSinceResumption > 3) && (!workerShowedUp) && (!provedJustCause)

/-- Complete ordered list of all 49 articles in Título V (Parte 2) (Arts. 489–537). -/
def articles : List ArticleRecord :=
  [ art489, art490, art491, art492, art493, art494, art495, art496, art497, art498
  , art499, art500, art501, art502, art503, art504, art505, art506, art507, art508
  , art509, art510, art511, art512, art513, art514, art515, art516, art517, art518
  , art519, art520, art521, art522, art523, art524, art525, art526, art527, art528
  , art529, art530, art531, art532, art533, art534, art535, art536, art537
  ]

/-! ## Verified Theorems (kernel-checked, zero incomplete proofs) -/

theorem count_exact : articles.length = 49 := by decide

theorem unique_ids : hasUniqueIds articles = true := by decide

theorem all_tituloV_part2_active : (activeArticles articles).length = 49 := by decide

theorem headcount_cliff_articles_exact :
    (headcountCliffArticles articles).map (·.id) = ["498", "515"] := by decide

theorem reformed_articles_exact :
    (articles.filter (fun a => match a.status with | .reformado _ => true | _ => false)).map (·.id) =
      ["491", "497", "514", "521"] := by decide

/-- Art. 498 CT: Without an enterprise committee, exactly 50% (5/10) fails and 50%+1 (6/10) passes. -/
theorem art498_half_plus_one_boundary :
    rule_art498_strikeDeclarationValid false false 5 10 = false ∧
    rule_art498_strikeDeclarationValid false false 6 10 = true := by
  decide

/-- Art. 515 CT: Exact 20% headcount floor on 11 workers rejects 2 workers (18.2%) and accepts 3 (27.3%). -/
theorem art515_twenty_percent_headcount_boundary :
    rule_art515_minServicesMet 2 11 = false ∧
    rule_art515_minServicesMet 3 11 = true := by
  decide

/-- Art. 506 vs. Art. 514 CT: Solidarity strike has a 3-day max duration after 3-day wait, whereas public-service notice mandates a 20-day wait, and solidarity strikers receive neither strike pay nor Art. 503 stability. -/
theorem art506_solidarity_no_pay_no_stability :
    rule_art506_solidarityStrikeTimingValid 3 3 = true ∧
    rule_art506_solidarityStrikeTimingValid 3 4 = false ∧
    rule_art514_publicServiceWaitElapsed 19 = false ∧
    rule_art514_publicServiceWaitElapsed 20 = true ∧
    rule_art504_strikePayEntitled true false false false false = false ∧
    rule_art503_oneYearStabilityGranted false true false false = false := by
  decide

/--
Art. 520 & Art. 628 CT vs. Mandato Constituyente No. 8 Art. 7:
At the 2026 SBU (`$482.00` = `48200` cents), Mandato 8's 2nd-instance ceiling (`$9,640.00`)
is more than 48× higher than literal CT Art. 628's frozen nominal `$200.00` cap, and for any
`sbuCents > 1000` ($10.00) Mandato 8 strictly exceeds literal CT Art. 628.
-/
theorem art520_mandato8_exceeds_frozen_ct628 (sbuCents : Cents) (hs : 1000 < sbuCents) :
    rule_art520_compulsionFineCapCents true false sbuCents <
    rule_art520_compulsionFineCapCents true true sbuCents := by
  unfold rule_art520_compulsionFineCapCents dollars
  simp only [↓reduceIte]
  have h : 20 * 1000 < 20 * sbuCents := Nat.mul_lt_mul_of_pos_left hs (by decide : 0 < 20)
  have heq : 200 * 100 = 20 * 1000 := by decide
  rw [heq]
  exact h

/-- Art. 533 & Art. 534 CT: Overstaying an authorized lockout flips directly to *despido intempestivo*. -/
theorem art533_534_lockout_overstay_flips_to_despido (authDays : Nat) :
    rule_art533_lockoutPaySuspended true authDays authDays = true ∧
    rule_art534_lockoutIsUnlawfulDismissal true (authDays + 1) authDays = true := by
  unfold rule_art533_lockoutPaySuspended rule_art534_lockoutIsUnlawfulDismissal
  simp

/-- Art. 495 CT: No auction deposit is due when the appraised property value does not exceed the worker's credit, even if the offer exceeds the credit. -/
theorem art495_appraisal_cap_exempts_deposit (appraisal credit offer : Cents)
    (h : appraisal ≤ credit) :
    rule_art495_auctionDepositRequiredCents appraisal credit offer = 0 := by
  unfold rule_art495_auctionDepositRequiredCents
  simp [Nat.not_lt_of_le h]

end EcuadorLaborLaw.Corpus.TituloV_Part2
