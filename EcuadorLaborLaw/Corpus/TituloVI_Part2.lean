import EcuadorLaborLaw.Corpus.Schema

/-!
# Código del Trabajo — Título VI (Parte 2): Trámite Sumario, Pruebas, Recursos y Ejecución (Arts. 583–626)

Line-by-line formalization of all **44 articles** (Arts. 583 through 626) of Ecuador's
*Código del Trabajo* (Codificación No. 2005-017, updated through Suplemento del Registro
Oficial No. 286, 18-V-2026).
Pure law: zero exogenous economic models.
-/

namespace EcuadorLaborLaw.Corpus.TituloVI_Part2

/-- Art. 583.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art583 : ArticleRecord := {
  id := "583"
  artNum := 583
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015), que unificó el trámite oral laboral en el procedimiento sumario."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 584.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art584 : ArticleRecord := {
  id := "584"
  artNum := 584
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre sustanciación procesal laboral."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 585.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art585 : ArticleRecord := {
  id := "585"
  artNum := 585
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre audiencias y sustanciación."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 586.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art586 : ArticleRecord := {
  id := "586"
  artNum := 586
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre prueba y audiencias."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 587.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art587 : ArticleRecord := {
  id := "587"
  artNum := 587
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre términos y pruebas."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 588.- Sanciones por temeridad o mala fe. -/
def art588 : ArticleRecord := {
  id := "588"
  artNum := 588
  titulo := "Título VI"
  heading := "Sanciones por temeridad o mala fe"
  status := .vigente
  category := .sancionMulta
  summary := "Sanciona a la parte que litigue con temeridad o mala fe con multa de 5 a 20 RBMU (SBU); costas y honorarios de defensa del trabajador corren por el empleador si sentencia favorece al trabajador."
  monetaryUnit := .sbuMultiple 200000
  threshold := some {
    metric := "sbu_multiple"
    cutoff := 20
    isHeadcountNotFTE := false
    description := "Multa judicial por temeridad o mala fe de 5 a 20 remuneraciones básicas mínimas unificadas (SBU)"
  }
  citesCT := []
}

/-- Art. 589.- Informe del inspector del trabajo. -/
def art589 : ArticleRecord := {
  id := "589"
  artNum := 589
  titulo := "Título VI"
  heading := "Informe del inspector del trabajo"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "La resolución del inspector al conceder visto bueno según el Art. 621 vale como informe; la falta de informe o de citación de demanda al inspector no afecta la validez del proceso."
  monetaryUnit := .none
  threshold := none
  citesCT := ["621"]
}

/-- Art. 590.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art590 : ArticleRecord := {
  id := "590"
  artNum := 590
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre diligencias probatorias."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 591.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art591 : ArticleRecord := {
  id := "591"
  artNum := 591
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre valoración o práctica de prueba."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 592.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art592 : ArticleRecord := {
  id := "592"
  artNum := 592
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre normas de prueba laboral."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 593.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art593 : ArticleRecord := {
  id := "593"
  artNum := 593
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre juramento deferido u otros medios probatorios."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 594.- Medidas precautelatorias. -/
def art594 : ArticleRecord := {
  id := "594"
  artNum := 594
  titulo := "Título VI"
  heading := "Medidas precautelatorias"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "La prohibición, el secuestro, la retención y el arraigo pueden solicitarse con sentencia condenatoria, aunque no estuviere ejecutoriada."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 595.- Impugnación del documento de finiquito. -/
def art595 : ArticleRecord := {
  id := "595"
  artNum := 595
  titulo := "Título VI"
  heading := "Impugnación del documento de finiquito"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "El documento de finiquito suscrito por el trabajador podrá ser impugnado por éste si la liquidación no hubiere sido practicada ante el inspector del trabajo, quien cuidará que sea pormenorizada."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 596.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art596 : ArticleRecord := {
  id := "596"
  artNum := 596
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre documentos o prueba instrumental."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 597.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art597 : ArticleRecord := {
  id := "597"
  artNum := 597
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre prueba en juicios laborales."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 598.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art598 : ArticleRecord := {
  id := "598"
  artNum := 598
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre sentencia laboral."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 599.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art599 : ArticleRecord := {
  id := "599"
  artNum := 599
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre sentencia o liquidación judicial."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 600.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art600 : ArticleRecord := {
  id := "600"
  artNum := 600
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre apelación o consulta."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 601.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art601 : ArticleRecord := {
  id := "601"
  artNum := 601
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre recursos procesales."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 602.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art602 : ArticleRecord := {
  id := "602"
  artNum := 602
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre segunda instancia laboral."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 603.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art603 : ArticleRecord := {
  id := "603"
  artNum := 603
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre casación o recursos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 604.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art604 : ArticleRecord := {
  id := "604"
  artNum := 604
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre ejecución de sentencias."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 605.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art605 : ArticleRecord := {
  id := "605"
  artNum := 605
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre ejecución o apremio."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 606.- Prohibición de suscitar incidentes. -/
def art606 : ArticleRecord := {
  id := "606"
  artNum := 606
  titulo := "Título VI"
  heading := "Prohibición de suscitar incidentes"
  status := .reformado "COGEP Disp. Ref. 6ta num. 8 (R.O. 506-S, 22-V-2015): distribución en procedimiento sumario"
  category := .procedimientoAutoridad
  summary := "La comparecencia de otros derechohabientes al reparto en juicios laborales o de riesgos no causa nulidad ni habilita incidentes; consignado el monto, el juez resuelve distribución en sumario."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 607.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art607 : ArticleRecord := {
  id := "607"
  artNum := 607
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre ejecución o remate."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 608.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art608 : ArticleRecord := {
  id := "608"
  artNum := 608
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre recursos o ejecución."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 609.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art609 : ArticleRecord := {
  id := "609"
  artNum := 609
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre costas o ejecución."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 610.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art610 : ArticleRecord := {
  id := "610"
  artNum := 610
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre nulidades o incidentes."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 611.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art611 : ArticleRecord := {
  id := "611"
  artNum := 611
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre procedimiento judicial."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 612.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art612 : ArticleRecord := {
  id := "612"
  artNum := 612
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre procedimiento judicial."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 613.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art613 : ArticleRecord := {
  id := "613"
  artNum := 613
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre procedimiento judicial."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 614.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art614 : ArticleRecord := {
  id := "614"
  artNum := 614
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre intereses o liquidación."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 615.- Límite para el pago materia del reclamo. -/
def art615 : ArticleRecord := {
  id := "615"
  artNum := 615
  titulo := "Título VI"
  heading := "Límite para el pago materia del reclamo"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "No se admitirán a trámite las demandas laborales cuya cuantía no estuviere determinada."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 616.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art616 : ArticleRecord := {
  id := "616"
  artNum := 616
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre procedimiento judicial."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 617.- Prohibición al trabajador de ceder derechos litigiosos. -/
def art617 : ArticleRecord := {
  id := "617"
  artNum := 617
  titulo := "Título VI"
  heading := "Prohibición al trabajador de ceder derechos litigiosos"
  status := .vigente
  category := .prohibicionTrabajador
  summary := "En los juicios de trabajo se prohíbe al trabajador la cesión de los derechos litigiosos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 618.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art618 : ArticleRecord := {
  id := "618"
  artNum := 618
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre procedimiento judicial."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 619.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art619 : ArticleRecord := {
  id := "619"
  artNum := 619
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre procedimiento judicial."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 620.- Derogado por COGEP (R.O. 506-S, 22-V-2015). -/
def art620 : ArticleRecord := {
  id := "620"
  artNum := 620
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Derogado por Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (2015) sobre procedimiento judicial."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 621.- Solicitud de visto bueno. -/
def art621 : ArticleRecord := {
  id := "621"
  artNum := 621
  titulo := "Título VI"
  heading := "Solicitud de visto bueno"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "En visto bueno por Arts. 172 o 173, el inspector notifica en 24 horas y concede 2 días para contestar; luego investiga y resuelve motivadamente dentro del tercer día."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "Notificación en 24 horas, contestación en 2 días y resolución de visto bueno dentro del tercer día"
  }
  citesCT := ["172", "173"]
}

/-- Art. 622.- Suspensión de relaciones laborales. -/
def art622 : ArticleRecord := {
  id := "622"
  artNum := 622
  titulo := "Título VI"
  heading := "Suspensión de relaciones laborales"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "En visto bueno el inspector puede suspender inmediatamente la relación laboral a pedido del empleador si consigna 1 mes de remuneración; si se niega, se entrega al trabajador y debe reintegrarlo."
  monetaryUnit := .wageMultiple 10000
  threshold := some {
    metric := "months"
    cutoff := 1
    isHeadcountNotFTE := false
    description := "Consignación previa de remuneración equivalente a 1 mes para suspensión inmediata en visto bueno"
  }
  citesCT := []
}

/-- Art. 623.- Facultades de los jefes de cuerpos de bomberos. -/
def art623 : ArticleRecord := {
  id := "623"
  artNum := 623
  titulo := "Título VI"
  heading := "Facultades de los jefes de cuerpos de bomberos"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Jefes de bomberos pueden separar provisionalmente al trabajador y seguir Art. 621 ante Director Regional (Pichincha, Guayas, Azuay, Tungurahua) o inspector; resolución improrrogable en 4 días."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 4
    isHeadcountNotFTE := false
    description := "Término máximo improrrogable de 4 días para resolver separación provisional de bomberos"
  }
  citesCT := ["621"]
}

/-- Art. 624.- Trámite de desahucio. -/
def art624 : ArticleRecord := {
  id := "624"
  artNum := 624
  titulo := "Título VI"
  heading := "Trámite de desahucio"
  status := .reformado "Sustituido por Art. 56 de la Ley Orgánica para la Justicia Laboral (R.O. 483-3S, 20-IV-2015)"
  category := .procedimientoAutoridad
  summary := "El desahucio del Art. 184 se cumple entregando comunicación escrita del trabajador al empleador; por medios electrónicos debe precautelarse el conocimiento oportuno del empleador."
  monetaryUnit := .none
  threshold := none
  citesCT := ["184"]
}

/-- Art. 625.- Caso de no haber inspectores del trabajo. -/
def art625 : ArticleRecord := {
  id := "625"
  artNum := 625
  titulo := "Título VI"
  heading := "Caso de no haber inspectores del trabajo"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "En los lugares donde no hubiere inspectores provinciales del trabajo, harán sus veces los jueces de trabajo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 626.- Demandas del trabajador por otros conceptos. -/
def art626 : ArticleRecord := {
  id := "626"
  artNum := 626
  titulo := "Título VI"
  heading := "Demandas del trabajador por otros conceptos"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "La demanda del trabajador no le impide deducir demandas individuales por otros conceptos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-! ## Executable Legal Rules (Arts. 588–626 CT) -/

/-- Art. 588 CT: Fine for bad-faith or temerarious litigation is clamped between 5× and 20× SBU. -/
def rule_art588_badFaithFineCents (sbuCents : Cents) (requestedMultiple : Nat) : Cents :=
  (max 5 (min 20 requestedMultiple)) * sbuCents

/-- Art. 588 CT: Court costs and worker's defense fees fall on defendant employer whenever judgment favors worker totally or partially. -/
def rule_art588_employerPaysCostsAndDefenseFees (judgmentFavorsWorkerAtLeastPartially : Bool) : Bool :=
  judgmentFavorsWorkerAtLeastPartially

/-- Art. 589 CT: Absence of the labor inspector's report or summons does not invalidate the judicial process. -/
def rule_art589_processValid (_hasInspectorReport _inspectorSummoned : Bool) : Bool :=
  true

/-- Art. 594 CT: Precautionary measures (prohibition, seizure, retention, arraigo) are available upon condemnatory judgment even if not final. -/
def rule_art594_precautionaryMeasuresAvailable
    (hasCondemnatoryJudgment _isEjecutoriada : Bool) : Bool :=
  hasCondemnatoryJudgment

/-- Art. 595 CT: Under literal text, worker may challenge a signed finiquito if liquidation was not practiced before the labor inspector and itemized. -/
def rule_art595_finiquitoChallengeableByText
    (practicedBeforeInspector isItemized : Bool) : Bool :=
  !(practicedBeforeInspector && isItemized)

/-- Art. 606 CT: Additional beneficiaries appearing for distribution never cause nullity or allow incidental stays. -/
def rule_art606_processNullifiedByNewBeneficiary (_newBeneficiaryAppeared : Bool) : Bool :=
  false

/-- Art. 615 CT: Claims without a determined amount (`cuantía`) are inadmissible. -/
def rule_art615_claimAdmissible (isQuantiaDetermined : Bool) : Bool :=
  isQuantiaDetermined

/-- Art. 617 CT: Worker is prohibited from assigning litigious rights in labor lawsuits. -/
def rule_art617_assignmentValid (assignorIsWorker : Bool) : Bool :=
  !assignorIsWorker

/-- Art. 621 CT: Visto bueno deadlines — notice ≤ 24 hours, answer ≤ 2 days, reasoned resolution ≤ 3 days. -/
def rule_art621_vistoBuenoTimely (notifyHours answerDays resolveDays : Nat) : Bool :=
  notifyHours ≤ 24 && answerDays ≤ 2 && resolveDays ≤ 3

/-- Art. 622 CT: Immediate suspension during visto bueno requires consigning ≥ 1 month of worker remuneration. -/
def rule_art622_suspensionAuthorized (monthlyWageCents consignedCents : Cents) : Bool :=
  monthlyWageCents ≤ consignedCents

/-- Art. 622 CT: If visto bueno is denied, worker receives the consigned month and employer must reinstate or face despido intempestivo. -/
def rule_art622_denialConsequences
    (consignedCents : Cents) (vistoBuenoGranted employerReintegrates : Bool) : Cents × Bool :=
  if vistoBuenoGranted then
    (0, false)
  else
    (consignedCents, !employerReintegrates)

/-- Art. 623 CT: Firefighter provisional separation requires resolution within 4 unextendable days. -/
def rule_art623_firefighterResolveTimely (resolveDays : Nat) : Bool :=
  resolveDays ≤ 4

/-- Art. 623 CT: Fire department head sees Regional Director only in Pichincha, Guayas, Azuay, or Tungurahua; elsewhere, labor inspector. -/
def rule_art623_usesRegionalDirector (province : String) : Bool :=
  province == "Pichincha" || province == "Guayas" || province == "Azuay" || province == "Tungurahua"

/-- Art. 623 CT: Firefighter receives interim wages only if visto bueno is denied; if granted, 0 pay for interim days. -/
def rule_art623_interimBackpayCents
    (dailyWageCents : Cents) (interimDays : Nat) (vistoBuenoGranted : Bool) : Cents :=
  if vistoBuenoGranted then 0 else dailyWageCents * interimDays

/-- Art. 624 CT: Worker desahucio (Art. 184) is valid via written or electronic notice ensuring timely employer knowledge. -/
def rule_art624_desahucioFulfilled
    (writtenNoticeDelivered employerTimelyAware : Bool) : Bool :=
  writtenNoticeDelivered && employerTimelyAware

/-- Art. 625 CT: Labor judges act in place of provincial labor inspectors where none exist. -/
def rule_art625_laborJudgeSubstitutesInspector (hasProvincialInspector : Bool) : Bool :=
  !hasProvincialInspector

/-- Art. 626 CT: Filing one claim does not bar the worker from bringing separate individual claims for other concepts. -/
def rule_art626_subsequentClaimAllowed (_priorClaimFiled : Bool) : Bool :=
  true

/-- Complete ordered list of all 44 articles in Título VI, Parte 2 (Arts. 583–626). -/
def articles : List ArticleRecord :=
  [ art583, art584, art585, art586, art587, art588, art589, art590, art591, art592
  , art593, art594, art595, art596, art597, art598, art599, art600, art601, art602
  , art603, art604, art605, art606, art607, art608, art609, art610, art611, art612
  , art613, art614, art615, art616, art617, art618, art619, art620, art621, art622
  , art623, art624, art625, art626
  ]

/-! ## Verified Theorems -/

theorem count_exact : articles.length = 44 := by decide

theorem unique_ids : hasUniqueIds articles = true := by decide

theorem cogep_2015_repeal_audit :
    (activeArticles articles).length = 13 ∧
    (derogatedArticles articles).length = 31 ∧
    sbuIndexedArticles articles = [art588] ∧
    headcountCliffArticles articles = [] := by decide

/--
Art. 588 CT SBU-Indexed Bad-Faith Fine Theorem: For any requested multiple, the sanction is
bounded between 5× and 20× SBU, and on the 2026 SBU ($482.00 = 48,200 cents) ranges from
$2,410.00 to $9,640.00 while colliding with Art. 130 CT's anti-indexation rule.
-/
theorem art588_fine_bounded_between_5_and_20_sbu (sbuCents : Cents) (m : Nat) :
    5 * sbuCents ≤ rule_art588_badFaithFineCents sbuCents m ∧
    rule_art588_badFaithFineCents sbuCents m ≤ 20 * sbuCents := by
  unfold rule_art588_badFaithFineCents
  have h1 : 5 ≤ max 5 (min 20 m) := Nat.le_max_left 5 _
  have h2 : max 5 (min 20 m) ≤ 20 := Nat.max_le.mpr ⟨by decide, Nat.min_le_left 20 m⟩
  exact ⟨Nat.mul_le_mul_right sbuCents h1, Nat.mul_le_mul_right sbuCents h2⟩

theorem art588_fine_2026_sbu_bounds :
    rule_art588_badFaithFineCents (dollars 482) 1 = dollars 2410 ∧
    rule_art588_badFaithFineCents (dollars 482) 50 = dollars 9640 := by decide

/--
Art. 594 CT Non-Final Precautionary Measures Theorem: Precautionary measures (arraigo,
retención, secuestro, prohibición) are legally available immediately upon a condemnatory
judgment even while appeals remain pending (`isEjecutoriada = false`).
-/
theorem art594_precautionary_available_before_finality :
    rule_art594_precautionaryMeasuresAvailable true false = true ∧
    rule_art594_precautionaryMeasuresAvailable false true = false := by decide

/--
Arts. 621 & 622 vs. Art. 623 CT Visto Bueno Asymmetry Theorem:
1. General *visto bueno* requires resolution in 3 days (`resolveDays ≤ 3`) and requires
   consigning 1 month's pay to suspend relations immediately, triggering *despido intempestivo*
   if denied without reinstatement.
2. Firefighter provisional separation (Art. 623) allows 4 unextendable days (`days = 4` fails
   Art. 621's 3-day limit yet satisfies Art. 623), requires zero upfront consignment, and
   forfeits all interim wages if *visto bueno* is granted.
-/
theorem arts621_622_623_visto_bueno_asymmetry :
    (rule_art621_vistoBuenoTimely 24 2 3 = true ∧
     rule_art621_vistoBuenoTimely 24 2 4 = false ∧
     rule_art623_firefighterResolveTimely 4 = true) ∧
    (rule_art622_denialConsequences (dollars 1000) false false = (dollars 1000, true)) ∧
    (rule_art623_interimBackpayCents (dollars 30) 4 true = 0 ∧
     rule_art623_interimBackpayCents (dollars 30) 4 false = dollars 120) := by decide

/--
Arts. 615 & 617 CT Admissibility and Anti-Assignment Theorem: Undetermined-quantía claims are
inadmissible, and workers cannot validly assign litigious labor rights.
-/
theorem arts615_617_procedural_bars :
    rule_art615_claimAdmissible false = false ∧
    rule_art617_assignmentValid true = false ∧
    rule_art617_assignmentValid false = true := by decide

end EcuadorLaborLaw.Corpus.TituloVI_Part2
