import EcuadorLaborLaw.Corpus.Schema

/-!
# Código del Trabajo — Título III (Parte 1): Servicio Doméstico, Trabajo a Domicilio y Artesanos (Arts. 262–304)

Line-by-line formalization of all 44 enacted and repealed articles in the first part of
Title III (*De las modalidades del trabajo*) of Ecuador's *Código del Trabajo*
(Codificación No. 2005-017, updated through Suplemento del Registro Oficial No. 286, 18-V-2026):
- Capítulo I: Del servicio doméstico / trabajo remunerado del hogar (Arts. 262–270, incl. Art. 262.1)
- Capítulo II: Del trabajo a domicilio (Arts. 271–284)
- Capítulo III: De los artesanos (Arts. 285–304, incl. Art. innumerado sobre trabajador minero)

Pure law: zero exogenous economic models.
-/

namespace EcuadorLaborLaw.Corpus.TituloIII_Part1

/-! ## Capítulo I: Del Servicio Doméstico (Arts. 262–270) -/

/-- Art. 262.- Definición. -/
def art262 : ArticleRecord := {
  id := "262"
  artNum := 262
  titulo := "Título III"
  heading := "Definición"
  status := .reformado "Ley 2006-39 Art. 19 (R.O. 250, 13-IV-2006); sustituido por Ley s/n Art. 1 (R.O. 94-2S, 01-VIII-2025)"
  category := .modalidadEspecial
  summary := "Trabajo remunerado del hogar en relación de dependencia (puertas adentro, externo o parcial en uno o varios hogares); obliga afiliación al IESS y prohíbe labor a menores de 18 años salvo emancipados mayores de 15."
  monetaryUnit := .none
  threshold := some {
    metric := "age"
    cutoff := 18
    isHeadcountNotFTE := false
    description := "Prohibido trabajo del hogar a menores de 18 años, salvo adolescentes emancipados mayores de 15 años"
  }
  citesCT := []
}

/-- Art. 262.1.- Garantía de cuidado. -/
def art262_1 : ArticleRecord := {
  id := "262.1"
  artNum := 262
  titulo := "Título III"
  heading := "Garantía de cuidado"
  status := .reformado "Ley s/n Art. 2 (R.O. 94-2S, 01-VIII-2025) — artículo agregado"
  category := .derechoBeneficio
  summary := "El Estado garantiza acceso preferencial de los hijos e hijas de personas trabajadoras del hogar a centros de cuidado y educación sin distinción de edad, bajo ejecución de los Ministerios rectores."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 263.- Exclusión. -/
def art263 : ArticleRecord := {
  id := "263"
  artNum := 263
  titulo := "Título III"
  heading := "Exclusión"
  status := .reformado "Sustituido por Ley s/n Art. 4 (R.O. 94-2S, 01-VIII-2025)"
  category := .modalidadEspecial
  summary := "No son trabajadores remunerados del hogar, sino trabajadores sometidos al régimen general del Código del Trabajo, quienes prestan servicios en hoteles, bares, fondas, posadas, hospitales o análogos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 264.- Derogado. -/
def art264 : ArticleRecord := {
  id := "264"
  artNum := 264
  titulo := "Título III"
  heading := "Derogado"
  status := .derogado "Derogado por Art. 38 de Ley s/n (R.O. 483-3S, 10-IV-2015)"
  category := .derogado
  summary := "Artículo derogado por la Ley Orgánica para la Justicia Laboral (2015); fijaba anteriormente el período de prueba de 15 días y plazo del servicio doméstico."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 265.- Modalidad contractual. -/
def art265 : ArticleRecord := {
  id := "265"
  artNum := 265
  titulo := "Título III"
  heading := "Modalidad contractual"
  status := .reformado "Sustituido por Ley s/n Art. 39 (R.O. 483-3S, 20-IV-2015)"
  category := .modalidadEspecial
  summary := "Vencido el período de prueba, el contrato de trabajo doméstico se convierte en contrato por tiempo indefinido; para indemnización por despido intempestivo se computa la remuneración percibida."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 266.- Recepción temprana de denuncias. -/
def art266 : ArticleRecord := {
  id := "266"
  artNum := 266
  titulo := "Título III"
  heading := "Recepción temprana de denuncias"
  status := .reformado "Derogado por Ley s/n Art. 40 (R.O. 483-3S, 20-IV-2015); agregado por Ley s/n Art. 5 (R.O. 94-2S, 01-VIII-2025)"
  category := .procedimientoAutoridad
  summary := "El Ministerio rector del trabajo habilitará medios técnicos para denuncias (incluso anónimas) de trabajadoras del hogar; iniciará de oficio acciones, inspecciones y alertas en violencia o discriminación."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 267.- Caso del fallecimiento del empleador. -/
def art267 : ArticleRecord := {
  id := "267"
  artNum := 267
  titulo := "Título III"
  heading := "Caso del fallecimiento del empleador"
  status := .vigente
  category := .modalidadEspecial
  summary := "Si fallece el empleador, el contrato doméstico subsiste con sus herederos, quienes no podrán hacerlo cesar sino en los mismos casos en que hubiera podido hacerlo el difunto."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 268.- Alimentación, albergue y educación del doméstico (incluye Art. innumerado 2012). -/
def art268 : ArticleRecord := {
  id := "268"
  artNum := 268
  titulo := "Título III"
  heading := "Alimentación, albergue y educación del doméstico"
  status := .reformado "Ley 2006-39 Art. 20 (R.O. 250, 13-IV-2006); incluye Art. innumerado agregado por Ley s/n Art. 6 (R.O. 797-2S, 26-IX-2012)"
  category := .modalidadEspecial
  summary := "Obliga a proveer alimentación, albergue (salvo pacto) y facilitar educación, especialmente a adolescentes desde 15 años; artículo innumerado anexo garantiza jornada de 5 días / 40 horas y descanso en fin de semana."
  monetaryUnit := .none
  threshold := some {
    metric := "hours_week"
    cutoff := 40
    isHeadcountNotFTE := false
    description := "Jornada de 5 días o 40 horas semanales con descanso sábado y domingo (Art. innumerado 2012); protección educativa adolescente desde 15 años"
  }
  citesCT := []
}

/-- Art. 269.- Derogado. -/
def art269 : ArticleRecord := {
  id := "269"
  artNum := 269
  titulo := "Título III"
  heading := "Derogado"
  status := .derogado "Derogado por Art. 5 de Ley s/n (R.O. 797-2S, 26-IX-2012)"
  category := .derogado
  summary := "Artículo derogado por la Ley Orgánica para la Defensa de los Derechos Laborales (2012); regulaba anteriormente los días de descanso del servicio doméstico."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 270.- Imposibilidad para el trabajo. -/
def art270 : ArticleRecord := {
  id := "270"
  artNum := 270
  titulo := "Título III"
  heading := "Imposibilidad para el trabajo"
  status := .vigente
  category := .modalidadEspecial
  summary := "Si el trabajador doméstico queda imposibilitado por largo servicio al empleador, no podrá ser despedido y deberá ser conservado con recursos de subsistencia o jubilado; obliga también a herederos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-! ## Capítulo II: Del Trabajo a Domicilio (Arts. 271–284) -/

/-- Art. 271.- Trabajo a domicilio. -/
def art271 : ArticleRecord := {
  id := "271"
  artNum := 271
  titulo := "Título III"
  heading := "Trabajo a domicilio"
  status := .vigente
  category := .definicion
  summary := "Define el trabajo a domicilio como el que se ejecuta habitual o profesionalmente por cuenta de establecimientos o empresas comerciales en el lugar de residencia del trabajador."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 272.- Trabajadores a domicilio. -/
def art272 : ArticleRecord := {
  id := "272"
  artNum := 272
  titulo := "Título III"
  heading := "Trabajadores a domicilio"
  status := .vigente
  category := .definicion
  summary := "Son trabajadores a domicilio quienes realizan dicha labor sin distinción de sexo ni edad; excluye expresamente al servicio doméstico y al trabajo familiar."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 273.- Trabajo familiar. -/
def art273 : ArticleRecord := {
  id := "273"
  artNum := 273
  titulo := "Título III"
  heading := "Trabajo familiar"
  status := .vigente
  category := .definicion
  summary := "Trabajo familiar es el realizado por miembros de una familia bajo dirección de uno de ellos, siempre que habiten en la misma casa y no sean asalariados."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 274.- Empleadores en el trabajo a domicilio. -/
def art274 : ArticleRecord := {
  id := "274"
  artNum := 274
  titulo := "Título III"
  heading := "Empleadores en el trabajo a domicilio"
  status := .vigente
  category := .definicion
  summary := "Son empleadores los fabricantes, comerciantes, intermediarios, contratistas, subcontratistas o destajistas que encarguen trabajo a domicilio, suministren o no materiales y cualquiera sea la modalidad salarial."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 275.- Registro de trabajadores. -/
def art275 : ArticleRecord := {
  id := "275"
  artNum := 275
  titulo := "Título III"
  heading := "Registro de trabajadores"
  status := .reformado "Ley s/n Art. 41 (R.O. 483-3S, 20-IV-2015)"
  category := .obligacionEmpleador
  summary := "Todo dueño, director o gerente que encargue trabajo en residencia del trabajador debe llevar registro con nombres, domicilio, obra y remuneración, disponible para examen de inspectores en días y horas hábiles."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 276.- Libreta de trabajo. -/
def art276 : ArticleRecord := {
  id := "276"
  artNum := 276
  titulo := "Título III"
  heading := "Libreta de trabajo"
  status := .vigente
  category := .obligacionEmpleador
  summary := "El empleador debe entregar libreta al entregar materiales, consignando género, calidad, fecha, plazo, precio, valor de materiales, devolución, pago, reglas por pérdida o deterioro y datos del fiador."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 277.- Derogado. -/
def art277 : ArticleRecord := {
  id := "277"
  artNum := 277
  titulo := "Título III"
  heading := "Derogado"
  status := .derogado "Derogado por Art. 42 de Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .derogado
  summary := "Artículo derogado por la Ley Orgánica para la Justicia Laboral (2015); exigía anteriormente un registro ante la Dirección de Empleo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 278.- Multas a los trabajadores. -/
def art278 : ArticleRecord := {
  id := "278"
  artNum := 278
  titulo := "Título III"
  heading := "Multas a los trabajadores"
  status := .vigente
  category := .sancionMulta
  summary := "El Juez del Trabajo, a petición del empleador, puede imponer multas por obra defectuosa; ninguna multa excederá de la sexta parte (1/6) de la remuneración pagada por esa obra."
  monetaryUnit := .wageMultiple 1667
  threshold := none
  citesCT := []
}

/-- Art. 279.- Fijación de sueldos, salarios básicos y remuneraciones básicas mínimas unificadas. -/
def art279 : ArticleRecord := {
  id := "279"
  artNum := 279
  titulo := "Título III"
  heading := "Fijación de sueldos, salarios básicos y remuneraciones básicas mínimas unificadas"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "Las comisiones sectoriales y de trabajo fijarán de oficio o a petición de parte las remuneraciones mínimas por día o por obra para trabajadores a domicilio, por mayoría de votos y voto dirimente presidencial."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 280.- Factores para la fijación de los sueldos, salarios básicos y remuneraciones básicas mínimas unificadas. -/
def art280 : ArticleRecord := {
  id := "280"
  artNum := 280
  titulo := "Título III"
  heading := "Factores para la fijación de los sueldos, salarios básicos y remuneraciones básicas mínimas unificadas"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "Además de los criterios del Art. 126, las comisiones considerarán naturaleza del trabajo, precio corriente en plaza, salario en fábricas o talleres análogos del lugar y valor de materiales e instrumentos."
  monetaryUnit := .none
  threshold := none
  citesCT := ["126"]
}

/-- Art. 281.- Pago íntegro del sueldo, salario básico o remuneración básica mínima unificada. -/
def art281 : ArticleRecord := {
  id := "281"
  artNum := 281
  titulo := "Título III"
  heading := "Pago íntegro del sueldo, salario básico o remuneración básica mínima unificada"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "Las remuneraciones mínimas fijadas por la comisión deben pagarse íntegramente al trabajador a domicilio, sin deducción alguna para retribución de empresarios o contratistas."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 282.- Publicación de las decisiones. -/
def art282 : ArticleRecord := {
  id := "282"
  artNum := 282
  titulo := "Título III"
  heading := "Publicación de las decisiones"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Las decisiones salariales del Art. 279 se publicarán en el Registro Oficial y otros medios dispuestos; la tarifa debe fijarse en locales de entrega de materiales y recibo de obras."
  monetaryUnit := .none
  threshold := none
  citesCT := ["279"]
}

/-- Art. 283.- Atribuciones de los inspectores del trabajo. -/
def art283 : ArticleRecord := {
  id := "283"
  artNum := 283
  titulo := "Título III"
  heading := "Atribuciones de los inspectores del trabajo"
  status := .reformado "Ley s/n Art. 43 (R.O. 483-3S, 20-IV-2015) num. 1"
  category := .procedimientoAutoridad
  summary := "Inspectores deben verificar libreta (Art. 276) y registro, exhibición de tarifa salarial y pagos conformes, inspeccionar periódicamente locales donde laboren más de 5 obreros juntos y talleres peligrosos o insalubres."
  monetaryUnit := .none
  threshold := some {
    metric := "headcount"
    cutoff := 5
    isHeadcountNotFTE := true
    description := "Inspección periódica obligatoria cuando laboran juntos más de 5 obreros (conteo por cabezas)"
  }
  citesCT := ["276"]
}

/-- Art. 284.- Caso de enfermedad contagiosa. -/
def art284 : ArticleRecord := {
  id := "284"
  artNum := 284
  titulo := "Título III"
  heading := "Caso de enfermedad contagiosa"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Si los inspectores conocen de una enfermedad contagiosa en locales de trabajo a domicilio, deben dar parte a la Dirección Regional del Trabajo y a la autoridad sanitaria."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-! ## Capítulo III: De los Artesanos (Arts. 285–304) -/

/-- Art. 285.- A quiénes se considera artesanos. -/
def art285 : ArticleRecord := {
  id := "285"
  artNum := 285
  titulo := "Título III"
  heading := "A quiénes se considera artesanos"
  status := .reformado "Ley s/n Art. 44 (R.O. 483-3S, 20-IV-2015)"
  category := .modalidadEspecial
  summary := "Comprende maestros de taller, operarios, aprendices y artesanos autónomos; exige inversión no mayor al tope legal y hasta 15 operarios y 5 aprendices bajo dependencia, o trabajo manual sin taller ni operarios."
  monetaryUnit := .none
  threshold := some {
    metric := "headcount"
    cutoff := 15
    isHeadcountNotFTE := true
    description := "Máximo 15 operarios y 5 aprendices bajo dependencia (conteo bruto por cabezas, no FTE) más tope legal de inversión"
  }
  citesCT := []
}

/-- Art. 286.- Maestro de taller. -/
def art286 : ArticleRecord := {
  id := "286"
  artNum := 286
  titulo := "Título III"
  heading := "Maestro de taller"
  status := .vigente
  category := .modalidadEspecial
  summary := "Para ser maestro de taller se requiere ser mayor de 18 años con título profesional legal, abrir taller al público bajo dirección personal e inscribirse junto con sus operarios y aprendices en la DNERH."
  monetaryUnit := .none
  threshold := some {
    metric := "age"
    cutoff := 18
    isHeadcountNotFTE := false
    description := "Edad mínima mayor de 18 años para ejercer como maestro de taller"
  }
  citesCT := []
}

/-- Art. 287.- Artesano autónomo. -/
def art287 : ArticleRecord := {
  id := "287"
  artNum := 287
  titulo := "Título III"
  heading := "Artesano autónomo"
  status := .vigente
  category := .definicion
  summary := "Se considera artesano autónomo al que ejerce su oficio o arte manual por cuenta propia, pero sin título de maestro ni taller."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 288.- Operario. -/
def art288 : ArticleRecord := {
  id := "288"
  artNum := 288
  titulo := "Título III"
  heading := "Operario"
  status := .vigente
  category := .definicion
  summary := "Operario es el obrero que trabaja en un taller bajo la dirección y dependencia del maestro y que ha dejado de ser aprendiz."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 289.- Contratista. -/
def art289 : ArticleRecord := {
  id := "289"
  artNum := 289
  titulo := "Título III"
  heading := "Contratista"
  status := .vigente
  category := .definicion
  summary := "Se denomina contratista a la persona que encarga la ejecución de una obra a un artesano."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 290.- Facultades de artesanos y aprendices. -/
def art290 : ArticleRecord := {
  id := "290"
  artNum := 290
  titulo := "Título III"
  heading := "Facultades de artesanos y aprendices"
  status := .vigente
  category := .modalidadEspecial
  summary := "Los maestros titulados y artesanos autónomos pueden ejercer el artesanado y mantener talleres; aprendices y operarios pueden integrar cooperativas de producción y consumo de la Junta Nacional de Defensa del Artesano."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 291.- Obligaciones de los artesanos autónomos. -/
def art291 : ArticleRecord := {
  id := "291"
  artNum := 291
  titulo := "Título III"
  heading := "Obligaciones de los artesanos autónomos"
  status := .vigente
  category := .modalidadEspecial
  summary := "Para ejercer sus actividades profesionales, los artesanos autónomos deben cumplir el requisito de inscripción en la DNERH previsto en el numeral 3 del Art. 286."
  monetaryUnit := .none
  threshold := none
  citesCT := ["286"]
}

/-- Art. 292.- Título de maestro de taller. -/
def art292 : ArticleRecord := {
  id := "292"
  artNum := 292
  titulo := "Título III"
  heading := "Título de maestro de taller"
  status := .vigente
  category := .modalidadEspecial
  summary := "El título de maestro de taller se obtiene en establecimientos técnicos oficiales o autorizados, o ante tribunal reglamentado por la JNDA con los Ministerios de Educación/Cultura y Trabajo; convalida títulos anteriores."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 293.- Maestro de taller es empleador. -/
def art293 : ArticleRecord := {
  id := "293"
  artNum := 293
  titulo := "Título III"
  heading := "Maestro de taller es empleador"
  status := .vigente
  category := .modalidadEspecial
  summary := "El maestro de taller es empleador respecto de sus operarios y aprendices, con las limitaciones determinadas en la Ley de Defensa del Artesano."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 294.- Repútase contrato de trabajo. -/
def art294 : ArticleRecord := {
  id := "294"
  artNum := 294
  titulo := "Título III"
  heading := "Repútase contrato de trabajo"
  status := .vigente
  category := .modalidadEspecial
  summary := "Para fines de jurisdicción y procedimiento, se reputa contrato de trabajo aquel por el cual un artesano se compromete a ejecutar obra cierta, aporte él o el contratista los materiales."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 295.- Responsabilidad del artesano. -/
def art295 : ArticleRecord := {
  id := "295"
  artNum := 295
  titulo := "Título III"
  heading := "Responsabilidad del artesano"
  status := .vigente
  category := .modalidadEspecial
  summary := "El artesano responde por la entrega oportuna de la obra; por cada día de retardo el contratista tiene derecho a una rebaja del 1% sobre el precio pactado, sin que el descuento exceda el precio de la obra."
  monetaryUnit := .percentPool 100
  threshold := none
  citesCT := []
}

/-- Art. 296.- Normas para el caso de que el contratista no retire la obra. -/
def art296 : ArticleRecord := {
  id := "296"
  artNum := 296
  titulo := "Título III"
  heading := "Normas para el caso de que el contratista no retire la obra"
  status := .vigente
  category := .modalidadEspecial
  summary := "Si el contratista no retira la obra en 8 días: con material del artesano puede venderla y cobrar 10% de indemnización; con material ajeno la consigna para subasta (5 o 3 días) desde mitad del avalúo más 1% diario."
  monetaryUnit := .percentPool 1000
  threshold := some {
    metric := "days"
    cutoff := 8
    isHeadcountNotFTE := false
    description := "8 días de gracia para retiro tras vencimiento; 5 días (num. 2) o 3 días (num. 3) tras notificación judicial para subasta desde el 50% del avalúo"
  }
  citesCT := []
}

/-- Art. 297.- Obra no realizada con sujeción al contrato. -/
def art297 : ArticleRecord := {
  id := "297"
  artNum := 297
  titulo := "Título III"
  heading := "Obra no realizada con sujeción al contrato"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Si el contratista alega que la obra no se ejecutó conforme al contrato, el juez designará peritos para reconocimiento y fallará con criterio judicial según índole de la obra, precio y pruebas."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 298.- Falta de estipulación de precio. -/
def art298 : ArticleRecord := {
  id := "298"
  artNum := 298
  titulo := "Título III"
  heading := "Falta de estipulación de precio"
  status := .vigente
  category := .modalidadEspecial
  summary := "Si los contratantes no estipularon precio de la obra artesanal, regirá el precio corriente en plaza para la misma especie de obra o se lo fijará mediante avalúo pericial."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 299.- Cesación del trabajo. -/
def art299 : ArticleRecord := {
  id := "299"
  artNum := 299
  titulo := "Título III"
  heading := "Cesación del trabajo"
  status := .vigente
  category := .modalidadEspecial
  summary := "El contratista puede ordenar la cesación de la obra pagando al artesano los gastos, el valor confeccionado según avalúo de peritos judiciales y una indemnización fijada por el juez si hay desacuerdo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 300.- Responsabilidad por pérdida o deterioro de material. -/
def art300 : ArticleRecord := {
  id := "300"
  artNum := 300
  titulo := "Título III"
  heading := "Responsabilidad por pérdida o deterioro de material"
  status := .vigente
  category := .modalidadEspecial
  summary := "Si los materiales fueron suministrados por el contratista, el artesano no responde por su pérdida o deterioro sino cuando ocurra por culpa suya o de sus operarios o aprendices."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 301.- Alegación de nulidad. -/
def art301 : ArticleRecord := {
  id := "301"
  artNum := 301
  titulo := "Título III"
  heading := "Alegación de nulidad"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Para contratos del Art. 294 no rige el Art. 40 (cualquiera puede alegar nulidad según reglas generales) ni el juramento deferido del Capítulo Del Procedimiento (norma hoy derogada en Art. 593 por COGEP)."
  monetaryUnit := .none
  threshold := none
  citesCT := ["294", "40"]
}

/-- Art. 302.- Obligaciones de los artesanos calificados. -/
def art302 : ArticleRecord := {
  id := "302"
  artNum := 302
  titulo := "Título III"
  heading := "Obligaciones de los artesanos calificados"
  status := .vigente
  category := .modalidadEspecial
  summary := "Artesanos calificados por la JNDA están exentos de obligaciones patronales generales del Código, pero frente a operarios rigen remuneraciones mínimas, indemnización por despido intempestivo, vacaciones y jornada máxima."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 303.- Indemnizaciones. -/
def art303 : ArticleRecord := {
  id := "303"
  artNum := 303
  titulo := "Título III"
  heading := "Indemnizaciones"
  status := .vigente
  category := .riesgosTrabajo
  summary := "El IESS atenderá las indemnizaciones por accidentes y demás prestaciones a que tengan derecho los operarios artesanales, con cargo a los fondos de la Ley de Defensa del Artesano."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 304.- Exenciones (incluye Art. innumerado 2006 sobre trabajador minero). -/
def art304 : ArticleRecord := {
  id := "304"
  artNum := 304
  titulo := "Título III"
  heading := "Exenciones"
  status := .vigente
  category := .modalidadEspecial
  summary := "Artesanos en organizaciones clasistas o interprofesionales con personería jurídica gozan de la exención del Art. 302 inc. 1; artículo innumerado anexo (Ley 2006-60) ordena protección e inspección al trabajador minero."
  monetaryUnit := .none
  threshold := none
  citesCT := ["302"]
}

/-! ## Executable Legal Rules (Arts. 262, 263, 265, 268, 272, 273, 278, 283, 285, 286, 295, 296, 302, 304 CT) -/

/-- Art. 262 CT (reforma 2025): Prohibición de trabajo doméstico para menores de 18 años, salvo emancipados > 15 años. -/
def rule_art262_domesticWorkPermitted (age : Nat) (isEmancipated : Bool) : Bool :=
  18 ≤ age || (isEmancipated && 15 < age)

/-- Art. 263 CT (reforma 2025): Trabajadores en hoteles, bares, fondas, posadas u hospitales siguen régimen general, no hogar. -/
def rule_art263_isDomesticRegime (isPrivateHome isCommercialOrHospitalEstablishment : Bool) : Bool :=
  isPrivateHome && !isCommercialOrHospitalEstablishment

/-- Art. 265 CT (reforma 2015): Superado el período de prueba, el contrato doméstico se torna indefinido. -/
def rule_art265_isIndefiniteContract (trialPeriodExpired : Bool) : Bool :=
  trialPeriodExpired

/-- Art. 268 CT + Art. innumerado (2012): Jornada ordinaria de hasta 5 días y 40 horas semanales. -/
def rule_art268_withinDomesticSchedule (daysWorked hoursWorked : Nat) : Bool :=
  daysWorked ≤ 5 && hoursWorked ≤ 40

/-- Art. 268 CT (2006): Protección educativa obligatoria del empleador para adolescentes desde los 15 años cumplidos. -/
def rule_art268_adolescentEducationProtected (age : Nat) : Bool :=
  15 ≤ age

/-- Art. 272 CT: Trabajador a domicilio excluye servicio doméstico y trabajo familiar. -/
def rule_art272_isHomeWorker (isHomeBased isDomesticService isFamilyWork : Bool) : Bool :=
  isHomeBased && !isDomesticService && !isFamilyWork

/-- Art. 273 CT: Trabajo familiar requiere convivencia en la misma casa y ausencia de salario. -/
def rule_art273_isFamilyWork (sameHousehold isSalaried : Bool) : Bool :=
  sameHousehold && !isSalaried

/-- Art. 278 CT: Tope máximo de multa judicial por obra defectuosa (1/6 de la remuneración pagada por la obra). -/
def rule_art278_maxDefectFine (remunerationCents : Cents) : Cents :=
  remunerationCents / 6

/-- Art. 278 CT: Verifica si la multa judicial impuesta respeta el límite de la sexta parte. -/
def rule_art278_fineWithinCap (remunerationCents proposedFineCents : Cents) : Bool :=
  proposedFineCents ≤ rule_art278_maxDefectFine remunerationCents

/-- Art. 283 num. 3 CT: Inspección periódica obligatoria cuando laboran juntos más de 5 obreros (conteo por cabezas). -/
def rule_art283_periodicInspectionRequired (workersTogether : Nat) : Bool :=
  5 < workersTogether

/-- Art. 285 CT: Calificación de taller artesanal: hasta 15 operarios, hasta 5 aprendices y tope legal de inversión. -/
def rule_art285_qualifiesAsArtisan
    (operarios aprendices : Nat) (investmentWithinLegalCap : Bool) : Bool :=
  operarios ≤ 15 && aprendices ≤ 5 && investmentWithinLegalCap

/-- Art. 286 CT: Requisitos acumulativos para ser maestro de taller. -/
def rule_art286_isMasterArtisan
    (age : Nat) (hasLegalTitle hasPublicWorkshop isRegisteredDNERH : Bool) : Bool :=
  18 ≤ age && hasLegalTitle && hasPublicWorkshop && isRegisteredDNERH

/-- Art. 295 CT: Rebaja del 1% del precio pactado por cada día de retardo en la entrega, con tope del 100% del precio. -/
def rule_art295_lateDeliveryPenalty (agreedPriceCents : Cents) (daysLate : Nat) : Cents :=
  applyBps agreedPriceCents (min 10000 (daysLate * 100))

/-- Art. 296 CT: Vencimiento del plazo de 8 días para que el contratista retire la obra concluida. -/
def rule_art296_withdrawalGraceExpired (daysSinceCompletion : Nat) : Bool :=
  8 < daysSinceCompletion

/-- Art. 296 num. 1 CT: Indemnización del 10% del precio pactado si el artesano aportó materiales y vende la obra. -/
def rule_art296_num1_indemnity (agreedPriceCents : Cents) : Cents :=
  applyBps agreedPriceCents 1000

/-- Art. 296 nums. 2–3 CT: Días desde la notificación judicial antes de ordenar subasta (3 si aporte artesanal muy superior, 5 caso general). -/
def rule_art296_auctionWaitDays (artisanMaterialsSignificantlyHigher : Bool) : Nat :=
  if artisanMaterialsSignificantlyHigher then 3 else 5

/-- Art. 296 num. 2 CT: Indemnización del 1% diario por retardo del contratista en retirar y pagar obra consignada (sin tope legal explícito). -/
def rule_art296_num2_latePaymentIndemnity (agreedPriceCents : Cents) (daysLate : Nat) : Cents :=
  applyBps agreedPriceCents (daysLate * 100)

/-- Art. 296 num. 5 CT: Postura mínima admisible en subasta judicial (mitad del avalúo pericial). -/
def rule_art296_num5_minAuctionBid (appraisedValueCents : Cents) : Cents :=
  appraisedValueCents / 2

/-- Arts. 302 inc. 1 y 304 CT: Exención de obligaciones generales del empleador para artesanos calificados o agremiados. -/
def rule_art302_generalObligationsExempt (isQualifiedJNDA isUnionizedArtisan : Bool) : Bool :=
  isQualifiedJNDA || isUnionizedArtisan

/-- Complete ordered list of all 44 articles in Título III (Parte 1): Arts. 262–304. -/
def articles : List ArticleRecord :=
  [art262, art262_1, art263, art264, art265, art266, art267, art268, art269, art270,
   art271, art272, art273, art274, art275, art276, art277, art278, art279, art280,
   art281, art282, art283, art284, art285, art286, art287, art288, art289, art290,
   art291, art292, art293, art294, art295, art296, art297, art298, art299, art300,
   art301, art302, art303, art304]

/-! ## Verified Theorems (kernel-verified) -/

theorem count_exact : articles.length = 44 := by decide

theorem unique_ids : hasUniqueIds articles = true := by decide

theorem active_and_derogated_counts :
    (activeArticles articles).length = 41 ∧ (derogatedArticles articles).length = 3 := by
  decide

theorem headcount_cliff_count :
    (headcountCliffArticles articles).length = 2 := by
  decide

/--
Desfase normativo Arts. 262 (reforma 2025) vs. 268 (texto 2006):
Con exactamente 15 años cumplidos, Art. 268 aún contempla al adolescente doméstico en tutela
educativa (`true`), pero Art. 262 sustituido exige ser mayor de 18 años o emancipado *mayor*
de 15 (`false` incluso si está emancipado).
-/
theorem art262_vs_art268_age_15_mismatch :
    rule_art268_adolescentEducationProtected 15 = true ∧
    rule_art262_domesticWorkPermitted 15 false = false ∧
    rule_art262_domesticWorkPermitted 15 true = false := by
  decide

/--
Cliff de conteo bruto de cabezas en Art. 285 CT:
Contratar un decimosexto operario (sin importar horas ni FTE) hace perder la calificación
artesanal y activa todas las obligaciones patronales generales del Código del Trabajo.
-/
theorem art285_operario_16_cliff :
    rule_art285_qualifiesAsArtisan 15 5 true = true ∧
    rule_art285_qualifiesAsArtisan 16 5 true = false ∧
    rule_art285_qualifiesAsArtisan 15 6 true = false := by
  decide

/--
Art. 278 CT: La multa judicial por obra defectuosa de trabajadores a domicilio nunca puede
exceder la sexta parte de la remuneración pagada por la obra.
-/
theorem art278_one_sixth_cap_enforced (rem : Cents) :
    rule_art278_fineWithinCap rem (rem / 6) = true ∧
    rule_art278_fineWithinCap rem (rem / 6 + 1) = false := by
  unfold rule_art278_fineWithinCap rule_art278_maxDefectFine
  constructor
  · exact decide_eq_true (Nat.le_refl _)
  · exact decide_eq_false (Nat.not_le_of_gt (Nat.lt_succ_self _))

/--
Art. 295 CT: La rebaja del 1% diario por demora del artesano nunca supera el precio pactado
de la obra y se satura exactamente a los 100 días de retardo.
-/
theorem art295_penalty_capped_at_agreed_price (price : Cents) (days : Nat) :
    rule_art295_lateDeliveryPenalty price days ≤ price := by
  unfold rule_art295_lateDeliveryPenalty
  have hle : min 10000 (days * 100) ≤ 10000 := Nat.min_le_left 10000 (days * 100)
  calc
    applyBps price (min 10000 (days * 100)) ≤ applyBps price 10000 :=
      applyBps_mono_rate price hle
    _ = price := applyBps_full price

/--
Asimetría estatutaria entre Art. 295 CT y Art. 296 num. 2 CT:
Mientras Art. 295 topa la multa al artesano en el 100% del precio pactado, Art. 296 num. 2
no incluye tope para la indemnización del 1% diario por mora del contratista (al día 101 sobre
una obra de $100, supera el precio total de la obra).
-/
theorem art296_uncapped_delay_exceeds_art295_cap :
    rule_art295_lateDeliveryPenalty (dollars 100) 101 = dollars 100 ∧
    dollars 100 < rule_art296_num2_latePaymentIndemnity (dollars 100) 101 := by
  decide

end EcuadorLaborLaw.Corpus.TituloIII_Part1
