import EcuadorLaborLaw.Corpus.Schema

/-!
# Código del Trabajo — Título VI (Parte 1): Organización, Autoridades, Inspectores, Jurisdicción y Competencia (Arts. 538–582)

Line-by-line formalization of all **45 articles** (Arts. 538 through 582) of Ecuador's
*Código del Trabajo* (Codificación No. 2005-017, updated through Suplemento del Registro
Oficial No. 286, 18-V-2026).
Pure law: zero exogenous economic models.
-/

namespace EcuadorLaborLaw.Corpus.TituloVI_Part1

/-- Art. 538.- Autoridades y organismos. -/
def art538 : ArticleRecord := {
  id := "538"
  artNum := 538
  titulo := "Título VI"
  heading := "Autoridades y organismos"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Enumera las autoridades laborales: Ministerio de Trabajo y Empleo, Direcciones Regionales (Quito, Guayaquil, Cuenca, Ambato), Mediación Laboral, Juzgados/Tribunales y Empleo y Recursos Humanos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 539.- Atribuciones de las autoridades y organismos del trabajo. -/
def art539 : ArticleRecord := {
  id := "539"
  artNum := 539
  titulo := "Título VI"
  heading := "Atribuciones de las autoridades y organismos del trabajo"
  status := .reformado "Ley s/n, Art. 52 (R.O. 483-3S, 20-IV-2015)"
  category := .procedimientoAutoridad
  summary := "Asigna al Ministerio la rectoría en seguridad y prevención de riesgos y fija la jurisdicción provincial de las Direcciones Regionales de Quito (6), Guayaquil (6), Cuenca (5) y Ambato (5)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 540.- Dependencia del Ministerio de Trabajo y Empleo. -/
def art540 : ArticleRecord := {
  id := "540"
  artNum := 540
  titulo := "Título VI"
  heading := "Dependencia del Ministerio de Trabajo y Empleo"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Las Direcciones Regionales del Trabajo dependen del Ministerio de Trabajo y Empleo y someten a su aprobación sus reglamentos, normas, proyectos y planes de labor."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 541.- Plan de labores. -/
def art541 : ArticleRecord := {
  id := "541"
  artNum := 541
  titulo := "Título VI"
  heading := "Plan de labores"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Las Direcciones Regionales formulan anualmente su plan de labores, investigan condiciones locales, capacidad adquisitiva y precios para informar a comisiones sectoriales y solicitantes."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 542.- Atribuciones de las Direcciones Regionales del trabajo. -/
def art542 : ArticleRecord := {
  id := "542"
  artNum := 542
  titulo := "Título VI"
  heading := "Atribuciones de las Direcciones Regionales del trabajo"
  status := .reformado "Ley 2006-40, Art. 2 (R.O. 259, 27-IV-2006); Nota CRE 2008 Art. 120"
  category := .procedimientoAutoridad
  summary := "Atribuciones regionales: absolver consultas, unificar jurisprudencia administrativa, inspeccionar, sancionar, arbitraje voluntario y verificar certificados médicos de aptitud de menores (Art. 628)."
  monetaryUnit := .none
  threshold := none
  citesCT := ["628"]
}

/-- Art. 543.- Dependencias de las direcciones regionales del trabajo. -/
def art543 : ArticleRecord := {
  id := "543"
  artNum := 543
  titulo := "Título VI"
  heading := "Dependencias de las direcciones regionales del trabajo"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Las Direcciones Regionales cuentan con dependencias de Inspección, Estadística, Departamento de Seguridad e Higiene del Trabajo, Servicio Social Laboral y Organizaciones laborales."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 544.- Inspectores provinciales. -/
def art544 : ArticleRecord := {
  id := "544"
  artNum := 544
  titulo := "Título VI"
  heading := "Inspectores provinciales"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Los inspectores del trabajo serán provinciales."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 545.- Atribuciones de los inspectores del trabajo. -/
def art545 : ArticleRecord := {
  id := "545"
  artNum := 545
  titulo := "Título VI"
  heading := "Atribuciones de los inspectores del trabajo"
  status := .reformado "Ley s/n, Art. 53 (R.O. 483-3S, 20-IV-2015); R.O. 106-S (9-XI-2017); R.O. 559-S (16-V-2024)"
  category := .procedimientoAutoridad
  summary := "Atribuciones de inspectores: vigilar seguridad y cumplimiento laboral, visitas (Art. 542 num. 5), visto bueno, multas, y sanciones, reparación, protección y disculpas públicas por violencia y acoso."
  monetaryUnit := .none
  threshold := none
  citesCT := ["542"]
}

/-- Art. 546.- Responsabilidad de los inspectores del trabajo. -/
def art546 : ArticleRecord := {
  id := "546"
  artNum := 546
  titulo := "Título VI"
  heading := "Responsabilidad de los inspectores del trabajo"
  status := .vigente
  category := .sancionMulta
  summary := "Los inspectores del trabajo son responsables civil y penalmente si divulgan en forma maliciosa los procedimientos de fabricación y explotación conocidos en el ejercicio de sus funciones."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 547.- Sanciones. -/
def art547 : ArticleRecord := {
  id := "547"
  artNum := 547
  titulo := "Título VI"
  heading := "Sanciones"
  status := .vigente
  category := .sancionMulta
  summary := "Inspectores que se extralimiten en funciones son sancionados por el Director Regional del Trabajo con multa fija de US $4 (400 centavos) y destitución si actúan con parcialidad o malicia."
  monetaryUnit := .usdFixed 400
  threshold := none
  citesCT := []
}

/-- Art. 548.- Estadística del trabajo. -/
def art548 : ArticleRecord := {
  id := "548"
  artNum := 548
  titulo := "Título VI"
  heading := "Estadística del trabajo"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "La estadística del trabajo comprende registros de sindicatos, gremios y asociaciones de trabajadores y empleadores; empresas, fábricas y talleres; y riesgos del trabajo y conflictos colectivos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 549.- Oficinas de estadística. -/
def art549 : ArticleRecord := {
  id := "549"
  artNum := 549
  titulo := "Título VI"
  heading := "Oficinas de estadística"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "El servicio de estadística se confía a una oficina central en Quito (Ministerio de Trabajo), oficinas regionales en las Direcciones Regionales y oficinas provinciales o cantonales."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 550.- Atribuciones de la oficina central. -/
def art550 : ArticleRecord := {
  id := "550"
  artNum := 550
  titulo := "Título VI"
  heading := "Atribuciones de la oficina central"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "La oficina central tendrá la dirección e inspección de las demás oficinas y centralizará la estadística del trabajo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 551.- Ámbito del servicio de estadística. -/
def art551 : ArticleRecord := {
  id := "551"
  artNum := 551
  titulo := "Título VI"
  heading := "Ámbito del servicio de estadística"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "El servicio de estadística comprende las ramas de agricultura, industrias, comercio, transportes, trabajo a domicilio, servicio doméstico y artesanos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 552.- Prohibición de intervenir en caso de huelga. -/
def art552 : ArticleRecord := {
  id := "552"
  artNum := 552
  titulo := "Título VI"
  heading := "Prohibición de intervenir en caso de huelga"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Los funcionarios del servicio de estadística deben abstenerse de intervenir en caso de huelga y de proponer condiciones de trabajo inferiores a las que rigen en cada localidad."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 553.- Departamentos de Seguridad e Higiene del Trabajo. -/
def art553 : ArticleRecord := {
  id := "553"
  artNum := 553
  titulo := "Título VI"
  heading := "Departamentos de Seguridad e Higiene del Trabajo"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Adscritos a las Direcciones Regionales del Trabajo funcionarán departamentos de seguridad e higiene del trabajo, a cargo de médicos especialistas."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 554.- De sus funciones (Departamentos de Seguridad e Higiene del Trabajo). -/
def art554 : ArticleRecord := {
  id := "554"
  artNum := 554
  titulo := "Título VI"
  heading := "De sus funciones"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Funciones de los Departamentos de Seguridad e Higiene: vigilar locales de trabajo en prevención de riesgos, intervenir en comisiones centrales de calificación e instruir a inspectores."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 555.- De sus funciones (Dirección y Subdirecciones de Mediación Laboral). -/
def art555 : ArticleRecord := {
  id := "555"
  artNum := 555
  titulo := "Título VI"
  heading := "De sus funciones"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Corresponde a Mediación Laboral ejecutar programas de contacto obrero-patronal, realizar mediación obligatoria y previa a conflictos colectivos e impulsar la negociación colectiva."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 556.- De sus funciones (Dirección de Empleo y Recursos Humanos). -/
def art556 : ArticleRecord := {
  id := "556"
  artNum := 556
  titulo := "Título VI"
  heading := "De sus funciones"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "La Dirección de Empleo y Recursos Humanos orienta la fuerza laboral, ejecuta la política de empleo vía colocación, atiende migraciones laborales y registra ocupados y desocupados."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 557.- Servicio de colocación. -/
def art557 : ArticleRecord := {
  id := "557"
  artNum := 557
  titulo := "Título VI"
  heading := "Servicio de colocación"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "El servicio de colocación es público y gratuito para aproximar oferta y demanda laboral, emplear desocupados en obras públicas y reintegrar campesinos al agro (art. posterior derogado por Mandato 8)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 558.- Obligación de suministrar información. -/
def art558 : ArticleRecord := {
  id := "558"
  artNum := 558
  titulo := "Título VI"
  heading := "Obligación de suministrar información"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Para efectos de colocación, empleadores y trabajadores deben facilitar los datos pedidos; las oficinas públicas ejercen supervigilancia sobre las oficinas privadas de colocación."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 559.- Equilibrio en el mercado de trabajo. -/
def art559 : ArticleRecord := {
  id := "559"
  artNum := 559
  titulo := "Título VI"
  heading := "Equilibrio en el mercado de trabajo"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Cuando oferta y demanda no puedan cubrirse localmente, la Dirección de Empleo coordina el traslado de trabajadores desde zonas con exceso de oferta hacia zonas con demanda."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 560.- Derogado. -/
def art560 : ArticleRecord := {
  id := "560"
  artNum := 560
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Ley s/n, Art. 54 (R.O. 483-3S, 20-IV-2015)"
  category := .derogado
  summary := "Artículo derogado por el Art. 54 de la Ley Orgánica para la Justicia Laboral y Reconocimiento del Trabajo en el Hogar (R.O. 483-3S, 20-IV-2015)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 561.- Comisiones asesoras. -/
def art561 : ArticleRecord := {
  id := "561"
  artNum := 561
  titulo := "Título VI"
  heading := "Comisiones asesoras"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "En las oficinas central y regionales de colocación funciona una comisión asesora tripartita integrada por un delegado del Concejo Cantonal, un representante de empleadores y uno de trabajadores."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 562.- Derogado. -/
def art562 : ArticleRecord := {
  id := "562"
  artNum := 562
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Ley s/n, Art. 55 (R.O. 483-3S, 20-IV-2015)"
  category := .derogado
  summary := "Artículo derogado por el Art. 55 de la Ley Orgánica para la Justicia Laboral y Reconocimiento del Trabajo en el Hogar (R.O. 483-3S, 20-IV-2015)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 563.- Derogado. -/
def art563 : ArticleRecord := {
  id := "563"
  artNum := 563
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "Ley s/n, Art. 55 (R.O. 483-3S, 20-IV-2015)"
  category := .derogado
  summary := "Artículo derogado por el Art. 55 de la Ley Orgánica para la Justicia Laboral y Reconocimiento del Trabajo en el Hogar (R.O. 483-3S, 20-IV-2015)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 564.- Reglamentación del servicio de empleo y recursos humanos. -/
def art564 : ArticleRecord := {
  id := "564"
  artNum := 564
  titulo := "Título VI"
  heading := "Reglamentación del servicio de empleo y recursos humanos"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "El Presidente de la República reglamentará el servicio de empleo y recursos humanos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 565.- Juzgados del Trabajo y Tribunales de Conciliación y Arbitraje. -/
def art565 : ArticleRecord := {
  id := "565"
  artNum := 565
  titulo := "Título VI"
  heading := "Juzgados del Trabajo y Tribunales de Conciliación y Arbitraje"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Para la administración de justicia funcionan Juzgados del Trabajo y Tribunales de Conciliación y Arbitraje; remite nombramientos a la derogada Ley Orgánica de la Función Judicial (hoy COFJ)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 566.- Competencia de la Corte Nacional y de las Cortes Provinciales. -/
def art566 : ArticleRecord := {
  id := "566"
  artNum := 566
  titulo := "Título VI"
  heading := "Competencia de la Corte Nacional y de las Cortes Provinciales"
  status := .reformado "Ley s/n, Art. 57 (R.O. 483-3S, 20-IV-2015)"
  category := .procedimientoAutoridad
  summary := "La Corte Nacional y las Cortes Provinciales conocerán de las controversias del trabajo en virtud de los correspondientes recursos, conforme a las disposiciones legales aplicables."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 567.- Atribuciones de los Tribunales de Conciliación y Arbitraje. -/
def art567 : ArticleRecord := {
  id := "567"
  artNum := 567
  titulo := "Título VI"
  heading := "Atribuciones de los Tribunales de Conciliación y Arbitraje"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Los Tribunales de Conciliación y Arbitraje, en primera y segunda instancia, tienen las atribuciones determinadas en el Capítulo \"De los Conflictos Colectivos\"."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 568.- Derogado. -/
def art568 : ArticleRecord := {
  id := "568"
  artNum := 568
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "COGEP Disp. Derogatoria Octava (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del Código Orgánico General de Procesos (COGEP, R.O. 506-S, 22-V-2015)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 569.- Nombramiento de jueces y ejercicio de la judicatura del trabajo. -/
def art569 : ArticleRecord := {
  id := "569"
  artNum := 569
  titulo := "Título VI"
  heading := "Nombramiento de jueces y ejercicio de la judicatura del trabajo"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Requisitos de nombramiento, organización, deberes y subrogación de jueces del trabajo se remiten a la derogada Ley Orgánica de la Función Judicial (actualmente sustituida por el COFJ)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 570.- Derogado. -/
def art570 : ArticleRecord := {
  id := "570"
  artNum := 570
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "COGEP Disp. Derogatoria Octava (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 571.- Excepción de incompetencia. -/
def art571 : ArticleRecord := {
  id := "571"
  artNum := 571
  titulo := "Título VI"
  heading := "Excepción de incompetencia"
  status := .reformado "COGEP Disp. Ref. Sexta num. 4 (R.O. 506-S, 22-V-2015)"
  category := .procedimientoAutoridad
  summary := "En los juicios de trabajo, la incompetencia del juez podrá alegarse sólo como excepción previa."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 572.- Trámite de excusa. -/
def art572 : ArticleRecord := {
  id := "572"
  artNum := 572
  titulo := "Título VI"
  heading := "Trámite de excusa"
  status := .reformado "COGEP Disp. Ref. Sexta num. 5 (R.O. 506-S, 22-V-2015)"
  category := .procedimientoAutoridad
  summary := "En los juicios de trabajo se aplicarán las disposiciones que sobre excusa y recusación establece el Código Orgánico General de Procesos (COGEP)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 573.- Trámite de las controversias laborales. -/
def art573 : ArticleRecord := {
  id := "573"
  artNum := 573
  titulo := "Título VI"
  heading := "Trámite de las controversias laborales"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Las controversias a que diere lugar un contrato o relación de trabajo serán resueltas por las autoridades establecidas por este Código conforme al trámite que el mismo prescribe."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 574.- Derogado. -/
def art574 : ArticleRecord := {
  id := "574"
  artNum := 574
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "COGEP Disp. Derogatoria Octava (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 575.- Trámite de las controversias laborales. -/
def art575 : ArticleRecord := {
  id := "575"
  artNum := 575
  titulo := "Título VI"
  heading := "Trámite de las controversias laborales"
  status := .reformado "COGEP Disp. Ref. Sexta num. 6 (R.O. 506-S, 22-V-2015)"
  category := .procedimientoAutoridad
  summary := "Las controversias individuales de trabajo se sustanciarán en procedimiento sumario conforme lo prevé el Código Orgánico General de Procesos (COGEP)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 576.- Derogado. -/
def art576 : ArticleRecord := {
  id := "576"
  artNum := 576
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "COGEP Disp. Derogatoria Octava (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 577.- Solicitud y práctica de pruebas. -/
def art577 : ArticleRecord := {
  id := "577"
  artNum := 577
  titulo := "Título VI"
  heading := "Solicitud y práctica de pruebas"
  status := .reformado "COGEP Disp. Ref. Sexta num. 7 (R.O. 506-S, 22-V-2015)"
  category := .procedimientoAutoridad
  summary := "Los medios probatorios se presentan o anuncian conforme al COGEP; informes y certificaciones de entidades públicas o privadas hacen prueba, pudiendo pedirse exhibición o inspección a costa del solicitante."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 578.- Derogado. -/
def art578 : ArticleRecord := {
  id := "578"
  artNum := 578
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "COGEP Disp. Derogatoria Octava (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 579.- Derogado. -/
def art579 : ArticleRecord := {
  id := "579"
  artNum := 579
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "COGEP Disp. Derogatoria Octava (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 580.- Derogado. -/
def art580 : ArticleRecord := {
  id := "580"
  artNum := 580
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "COGEP Disp. Derogatoria Octava (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 581.- Derogado. -/
def art581 : ArticleRecord := {
  id := "581"
  artNum := 581
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "COGEP Disp. Derogatoria Octava (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 582.- Derogado. -/
def art582 : ArticleRecord := {
  id := "582"
  artNum := 582
  titulo := "Título VI"
  heading := "Derogado"
  status := .derogado "COGEP Disp. Derogatoria Octava (R.O. 506-S, 22-V-2015)"
  category := .derogado
  summary := "Artículo derogado por la Disposición Derogatoria Octava del COGEP (R.O. 506-S, 22-V-2015)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-! ## Executable Legal Rules (Arts. 539, 542, 545–547, 552, 557, 561, 571, 575, 577 CT) -/

/-- Regional Labor Directorates established by Art. 538 num. 2 & Art. 539 CT. -/
inductive RegionalDirectorate where
  | quito
  | guayaquil
  | cuenca
  | ambato
  deriving DecidableEq, Repr

/-- All 24 provinces of Ecuador (22 listed in Art. 539 + 2 created in 2007). -/
inductive Province where
  | carchi | imbabura | pichincha | sucumbios | napo | orellana
  | esmeraldas | manabi | losRios | guayas | elOro | galapagos
  | canar | azuay | loja | moronaSantiago | zamoraChinchipe
  | cotopaxi | tungurahua | chimborazo | bolivar | pastaza
  | santoDomingoTsachilas | santaElena
  deriving DecidableEq, Repr

def allProvinces : List Province :=
  [ .carchi, .imbabura, .pichincha, .sucumbios, .napo, .orellana
  , .esmeraldas, .manabi, .losRios, .guayas, .elOro, .galapagos
  , .canar, .azuay, .loja, .moronaSantiago, .zamoraChinchipe
  , .cotopaxi, .tungurahua, .chimborazo, .bolivar, .pastaza
  , .santoDomingoTsachilas, .santaElena
  ]

/-- Art. 539 CT: Territorial jurisdiction of the 4 statutory Regional Labor Directorates (covers 22 provinces; omits 2 provinces created in 2007). -/
def rule_art539_regionalDirectorate : Province → Option RegionalDirectorate
  | .carchi | .imbabura | .pichincha | .sucumbios | .napo | .orellana => some .quito
  | .esmeraldas | .manabi | .losRios | .guayas | .elOro | .galapagos => some .guayaquil
  | .canar | .azuay | .loja | .moronaSantiago | .zamoraChinchipe => some .cuenca
  | .cotopaxi | .tungurahua | .chimborazo | .bolivar | .pastaza => some .ambato
  | .santoDomingoTsachilas | .santaElena => none

/-- Art. 539 (2015 reform) CT: Ministry of Labor holds national regulatory rectorship over workplace safety and risk prevention. -/
def rule_art539_ministrySafetyRector (isOccupationalSafetyOrRiskPrevention : Bool) : Bool :=
  isOccupationalSafetyOrRiskPrevention

/-- Art. 542 num. 10 CT: Absence of minor medical fitness certificate triggers sanction referral under Art. 628 CT. -/
def rule_art542_requiresArt628Sanction (employsMinor hasMedicalFitnessCert : Bool) : Bool :=
  employsMinor && !hasMedicalFitnessCert

/-- Art. 545 nums. 8–12 (R.O. 559-S, 16-V-2024) CT: Mandatory inspector actions upon proven workplace violence or harassment. -/
structure HarassmentInspectionOutcome where
  pecuniarySanctionAgainstEmployer : Bool
  reparationAndSupportMeasures : Bool
  protectiveMeasuresForVictimsAndWitnesses : Bool
  publicApologyAuthorized : Bool
  digitalPublicNoticeOrdered : Bool
  deriving DecidableEq, Repr

def rule_art545_harassmentOutcome
    (harassmentProven isDigitalMedium perpetratorIdentified : Bool) : HarassmentInspectionOutcome :=
  if !harassmentProven then
    { pecuniarySanctionAgainstEmployer := false
    , reparationAndSupportMeasures := false
    , protectiveMeasuresForVictimsAndWitnesses := false
    , publicApologyAuthorized := false
    , digitalPublicNoticeOrdered := false
    }
  else
    { pecuniarySanctionAgainstEmployer := true
    , reparationAndSupportMeasures := true
    , protectiveMeasuresForVictimsAndWitnesses := true
    , publicApologyAuthorized := perpetratorIdentified
    , digitalPublicNoticeOrdered := isDigitalMedium && !perpetratorIdentified
    }

/-- Art. 546 CT: Civil and criminal liability of labor inspectors for malicious disclosure of manufacturing/operating secrets. -/
def rule_art546_civilAndCriminalLiability (maliciousTradeSecretDisclosure : Bool) : Bool :=
  maliciousTradeSecretDisclosure

/-- Art. 547 CT: Frozen nominal fine of US $4.00 (400 cents) for inspector overreach, plus dismissal for partiality or malice. -/
def rule_art547_inspectorOverreachFineCents (exceededAuthority : Bool) : Cents :=
  if exceededAuthority then dollars 4 else 0

def rule_art547_inspectorDismissal (actedWithPartialityOrMalice : Bool) : Bool :=
  actedWithPartialityOrMalice

/-- Art. 552 CT: Statistics service officials are prohibited from intervening in strikes or proposing sub-local work conditions. -/
def rule_art552_statsOfficialActionPermitted
    (intervenesInStrike proposesSubLocalConditions : Bool) : Bool :=
  !intervenesInStrike && !proposesSubLocalConditions

/-- Art. 557 CT: Public placement service is strictly free of charge (`0` cents). -/
def rule_art557_placementFeeCents : Cents := 0

/-- Art. 561 CT: Tripartite advisory commission requires 1 municipal council delegate, 1 employer rep, and 1 worker rep. -/
def rule_art561_tripartiteCommissionValid
    (hasCantonalDelegate hasEmployerRep hasWorkerRep : Bool) : Bool :=
  hasCantonalDelegate && hasEmployerRep && hasWorkerRep

/-- Art. 571 (COGEP 2015) CT: Lack of judicial competence may be pleaded only as a preliminary exception. -/
def rule_art571_incompetencePleaAdmissible (pleadedAsPreliminaryException : Bool) : Bool :=
  pleadedAsPreliminaryException

/-- Art. 575 (COGEP 2015) CT: Individual labor controversies follow the COGEP summary procedure. -/
def rule_art575_usesSummaryProcedure (isIndividualLaborControversy : Bool) : Bool :=
  isIndividualLaborControversy

/-- Art. 577 (COGEP 2015) CT: Document exhibition/inspection requested by a party is borne at the requester's own expense. -/
def rule_art577_requesterBearsExhibitionCost (requestedDocumentExhibition : Bool) : Bool :=
  requestedDocumentExhibition

/-- Complete ordered list of all 45 articles in Título VI, Parte 1 (Arts. 538–582). -/
def articles : List ArticleRecord :=
  [ art538, art539, art540, art541, art542, art543, art544, art545, art546, art547
  , art548, art549, art550, art551, art552, art553, art554, art555, art556, art557
  , art558, art559, art560, art561, art562, art563, art564, art565, art566, art567
  , art568, art569, art570, art571, art572, art573, art574, art575, art576, art577
  , art578, art579, art580, art581, art582
  ]

/-! ## Verified Theorems -/

theorem count_exact : articles.length = 45 := by decide

theorem unique_ids : hasUniqueIds articles = true := by decide

theorem structural_audit_counts :
    (activeArticles articles).length = 33 ∧
    (derogatedArticles articles).length = 12 ∧
    legacyNominalArticles articles = [art547] ∧
    headcountCliffArticles articles = [] := by decide

/--
Art. 539 CT Codification Territory Gap Theorem: The 2005 codified text assigns exactly 22 of
Ecuador's 24 provinces across the 4 Regional Directorates (`6 + 6 + 5 + 5`), leaving Santo
Domingo de los Tsáchilas and Santa Elena (created in 2007) unassigned (`none`).
-/
theorem art539_statutory_province_gap :
    allProvinces.length = 24 ∧
    (allProvinces.filter (fun p => (rule_art539_regionalDirectorate p).isSome)).length = 22 ∧
    rule_art539_regionalDirectorate .santoDomingoTsachilas = none ∧
    rule_art539_regionalDirectorate .santaElena = none := by decide

/--
Art. 547 CT Frozen Nominal Fine Theorem: The statutory fine for a labor inspector who exceeds
authority remains frozen at US $4.00 (`400` cents), strictly below 1% of the 2026 SBU (`$482`).
-/
theorem art547_frozen_4_usd_fine_below_1pct_of_2026_sbu :
    rule_art547_inspectorOverreachFineCents true = dollars 4 ∧
    rule_art547_inspectorOverreachFineCents true * 100 < dollars 482 := by decide

/--
Art. 545 (2024 Violence & Harassment Reform) CT Theorem: Proven harassment mandates both
pecuniary sanctions and reparation/protection measures, and when committed via digital media
without an identified perpetrator, triggers a public digital notice rather than perpetrator apology.
-/
theorem art545_2024_digital_unidentified_harassment_remedy :
    let out := rule_art545_harassmentOutcome true true false
    out.pecuniarySanctionAgainstEmployer = true ∧
    out.reparationAndSupportMeasures = true ∧
    out.digitalPublicNoticeOrdered = true ∧
    out.publicApologyAuthorized = false := by decide

/--
Arts. 571, 575 & 568–582 COGEP Procedural Overhaul Theorem: Post-2015, incompetence may only be
pleaded as a preliminary exception (`false` otherwise), individual disputes route exclusively
to summary procedure, and 9 procedural articles in this slice were repealed by COGEP.
-/
theorem cogep_2015_procedural_overhaul :
    rule_art571_incompetencePleaAdmissible false = false ∧
    rule_art571_incompetencePleaAdmissible true = true ∧
    rule_art575_usesSummaryProcedure true = true ∧
    ([art568, art570, art574, art576, art578, art579, art580, art581, art582].all
      (fun a => a.status.isDerogado)) = true := by decide

end EcuadorLaborLaw.Corpus.TituloVI_Part1
