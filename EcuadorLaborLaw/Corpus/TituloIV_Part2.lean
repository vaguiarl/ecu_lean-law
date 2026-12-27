import EcuadorLaborLaw.Corpus.Schema

/-!
# Código del Trabajo — Título IV (Parte 2): Riesgos del Trabajo — Comisiones, Prevención, Reglamento Interno y Tabla (Arts. 394–439)

Line-by-line formalization of all **46 articles** (Arts. 394 through 439) of Ecuador's
*Código del Trabajo* (Codificación No. 2005-017, updated through Suplemento del Registro
Oficial No. 286, 18-V-2026).
Pure law: zero exogenous economic models.
-/

namespace EcuadorLaborLaw.Corpus.TituloIV_Part2

/-- Art. 394.- Remuneración no pactada. -/
def art394 : ArticleRecord := {
  id := "394"
  artNum := 394
  titulo := "Título IV"
  heading := "Remuneración no pactada"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Si no se pactó sueldo o jornal, se considera equivalente al pagado por el mismo empleador por servicios iguales (no inferior al mínimo legal) o según las pautas del artículo anterior."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 395.- Cuantía de la indemnización. -/
def art395 : ArticleRecord := {
  id := "395"
  artNum := 395
  titulo := "Título IV"
  heading := "Cuantía de la indemnización"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Para indemnizar a trabajadores no afiliados al IESS se tomarán en consideración las mismas cantidades que paga dicho Instituto a sus afiliados."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 396.- Estipulación de indemnizaciones. -/
def art396 : ArticleRecord := {
  id := "396"
  artNum := 396
  titulo := "Título IV"
  heading := "Estipulación de indemnizaciones"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Los trabajadores podrán estipular con sus empleadores indemnizaciones mayores que las establecidas por este Código para accidentes o enfermedades profesionales."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 397.- Prestación de primeros auxilios. -/
def art397 : ArticleRecord := {
  id := "397"
  artNum := 397
  titulo := "Título IV"
  heading := "Prestación de primeros auxilios"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Aun por fuerza mayor extraña al trabajo, si el accidente ocurre en el lugar de labores, el empleador debe prestar primeros auxilios; si no lo hace, multa de $8 a $40 en beneficio del trabajador."
  monetaryUnit := .usdFixed 4000
  threshold := none
  citesCT := []
}

/-- Art. 398.- Aumento de las indemnizaciones. -/
def art398 : ArticleRecord := {
  id := "398"
  artNum := 398
  titulo := "Título IV"
  heading := "Aumento de las indemnizaciones"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Las indemnizaciones del Título IV se aumentan en un 50% cuando el riesgo se produzca por inobservancia patronal de las precauciones legales o reglamentarias de prevención."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 399.- Prohibición de enajenar. -/
def art399 : ArticleRecord := {
  id := "399"
  artNum := 399
  titulo := "Título IV"
  heading := "Prohibición de enajenar"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Los derechos de trabajadores o derechohabientes bajo este título no pueden cederse, compensarse, retenerse ni embargarse, ni pactarse otra forma de pago."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 400.- Descuento por anticipo de salario. -/
def art400 : ArticleRecord := {
  id := "400"
  artNum := 400
  titulo := "Título IV"
  heading := "Descuento por anticipo de salario"
  status := .vigente
  category := .riesgosTrabajo
  summary := "De la indemnización debida por el empleador se descontará lo adeudado por anticipos de salario, siempre que el descuento no exceda del 10% del monto total de la indemnización."
  monetaryUnit := .none
  threshold := some {
    metric := "bps"
    cutoff := 1000
    isHeadcountNotFTE := false
    description := "Tope máximo de descuento por anticipos de salario: 10% (1000 bps) de la indemnización"
  }
  citesCT := []
}

/-- Art. 401.- Crédito privilegiado. -/
def art401 : ArticleRecord := {
  id := "401"
  artNum := 401
  titulo := "Título IV"
  heading := "Crédito privilegiado"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Lo debido por concepto de indemnizaciones de riesgos del trabajo se tendrá como crédito privilegiado, con preferencia incluso sobre créditos hipotecarios."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 402.- Pago de indemnizaciones. -/
def art402 : ArticleRecord := {
  id := "402"
  artNum := 402
  titulo := "Título IV"
  heading := "Pago de indemnizaciones"
  status := .reformado "Art. 23 de la Ley 2006-39 (R.O. 250, 13-IV-2006): sustituye referencia por Juez de la Niñez y Adolescencia"
  category := .procedimientoAutoridad
  summary := "Plazo de pago fijado por inspector entre 30 y 60 días; pago directo con acta. La mora genera acción judicial con recargo de oficio del 50% y pensiones vencidas dobladas."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 60
    isHeadcountNotFTE := false
    description := "Plazo para pagar indemnización fijado por inspector: mínimo 30 días, máximo 60 días"
  }
  citesCT := []
}

/-- Art. 403.- Prescripción de las acciones. -/
def art403 : ArticleRecord := {
  id := "403"
  artNum := 403
  titulo := "Título IV"
  heading := "Prescripción de las acciones"
  status := .reformado "Sustituido por Art. 3 de la Ley 2006-28 (R.O. 198, 30-I-2006); fe de erratas R.O. 223, 7-III-2006"
  category := .prescripcionPlazo
  summary := "Prescriben en 3 años desde el accidente o enfermedad; si el daño es posterior, desde el informe médico del IESS con dictamen de Comisión Calificadora, pero nunca después de 4 años del evento."
  monetaryUnit := .none
  threshold := some {
    metric := "years"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "Prescripción ordinaria de 3 años desde accidente/informe IESS, con caducidad absoluta a los 4 años"
  }
  citesCT := []
}

/-- Art. 404.- Integración de las comisiones. -/
def art404 : ArticleRecord := {
  id := "404"
  artNum := 404
  titulo := "Título IV"
  heading := "Integración de las comisiones"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Las Comisiones Calificadoras de Riesgos se integran por el inspector del trabajo o delegado del Director Regional (presidente), un médico del IESS y un médico municipal."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 405.- Informes de las comisiones. -/
def art405 : ArticleRecord := {
  id := "405"
  artNum := 405
  titulo := "Título IV"
  heading := "Informes de las comisiones"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "La Comisión Calificadora informa ante jueces y autoridades sobre naturaleza de lesiones/enfermedades y clase de incapacidad; en muerte basta informe del médico tratante (revisable)."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 406.- Comisiones especiales. -/
def art406 : ArticleRecord := {
  id := "406"
  artNum := 406
  titulo := "Título IV"
  heading := "Comisiones especiales"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Donde no hubiere Comisión Calificadora, el juez o autoridad designará una comisión especial integrada por uno o más facultativos o personas entendidas en la materia."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 407.- Fundamento de los informes. -/
def art407 : ArticleRecord := {
  id := "407"
  artNum := 407
  titulo := "Título IV"
  heading := "Fundamento de los informes"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Los informes periciales se basarán en exámenes clínicos completos y, de ser menester, de laboratorio y electrocardiológicos, oyendo a médicos especialistas o al dispensario del IESS más próximo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 408.- Comisiones centrales de calificación. -/
def art408 : ArticleRecord := {
  id := "408"
  artNum := 408
  titulo := "Título IV"
  heading := "Comisiones centrales de calificación"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Funcionan en Quito, Guayaquil, Cuenca y Ambato, presididas por el Director Regional del Trabajo e integradas por un médico del Seguro Social y un médico de Seguridad e Higiene del Trabajo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 409.- Atribuciones de las comisiones centrales. -/
def art409 : ArticleRecord := {
  id := "409"
  artNum := 409
  titulo := "Título IV"
  heading := "Atribuciones de las comisiones centrales"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Dictaminan revisión de lista de enfermedades y cuadro valorativo, absuelven consultas y revisan informes de comisiones cuando la cuantía de la demanda exceda de US $ 200 (Arts. 406 y 539)."
  monetaryUnit := .usdFixed 20000
  threshold := some {
    metric := "usd_cents"
    cutoff := 20000
    isHeadcountNotFTE := false
    description := "Cuantía mínima superior a US $200.00 (20000 cents) para revisión por Comisión Central"
  }
  citesCT := ["406", "539"]
}

/-- Art. 410.- Obligaciones respecto de la prevención de riesgos. -/
def art410 : ArticleRecord := {
  id := "410"
  artNum := 410
  titulo := "Título IV"
  heading := "Obligaciones respecto de la prevención de riesgos"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Empleadores deben asegurar condiciones sin peligro para salud o vida; trabajadores deben acatar medidas de prevención, seguridad e higiene, cuya omisión es justa causa de terminación."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 411.- Planos para construcciones. -/
def art411 : ArticleRecord := {
  id := "411"
  artNum := 411
  titulo := "Título IV"
  heading := "Planos para construcciones"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Sin perjuicio de ordenanzas municipales, los planos para construcción o habilitación de fábricas serán aprobados por el Director Regional del Trabajo previo estudio con médico de Seguridad e Higiene."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 412.- Preceptos para la prevención de riesgos. -/
def art412 : ArticleRecord := {
  id := "412"
  artNum := 412
  titulo := "Título IV"
  heading := "Preceptos para la prevención de riesgos"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Exige iluminación, ventilación, limpieza, revisión de máquinas, servicios higiénicos, control IESS y ficha de salud (multa Art. 628; 30 días de resistencia es causal), mascarillas y fajas abdominales."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 30
    isHeadcountNotFTE := false
    description := "30 días tras notificación para obtener ficha de salud antes de configurar causal de terminación"
  }
  citesCT := ["628"]
}

/-- Art. 413.- Prohibición de fumar. -/
def art413 : ArticleRecord := {
  id := "413"
  artNum := 413
  titulo := "Título IV"
  heading := "Prohibición de fumar"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Se prohíbe fumar en los locales de trabajo de las fábricas."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 414.- Medios preventivos. -/
def art414 : ArticleRecord := {
  id := "414"
  artNum := 414
  titulo := "Título IV"
  heading := "Medios preventivos"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Quienes trabajen expuestos a perder la vista (esmeriladores, soldadores, picapedreros, etc.) deben usar medios preventivos adecuados por su cuenta si son independientes, o dotados por el empleador."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 415.- Condición de los andamios. -/
def art415 : ArticleRecord := {
  id := "415"
  artNum := 415
  titulo := "Título IV"
  heading := "Condición de los andamios"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Los andamios de altura superior a 3 metros usados en construcción o reparación estarán provistos a cada lado de un pasamano de defensa de al menos 90 centímetros de altura."
  monetaryUnit := .none
  threshold := some {
    metric := "meters"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "Andamios > 3 m de altura requieren pasamano bilateral >= 90 cm"
  }
  citesCT := []
}

/-- Art. 416.- Prohibición de limpieza de máquinas en marcha. -/
def art416 : ArticleRecord := {
  id := "416"
  artNum := 416
  titulo := "Título IV"
  heading := "Prohibición de limpieza de máquinas en marcha"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Prohíbe la limpieza de máquinas en marcha; para otros mecanismos peligrosos se adoptarán los procedimientos o medios de protección necesarios."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 417.- Límite máximo del transporte manual. -/
def art417 : ArticleRecord := {
  id := "417"
  artNum := 417
  titulo := "Título IV"
  heading := "Límite máximo del transporte manual"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Prohíbe el transporte manual soportado totalmente por un trabajador de cargas superiores a 175 libras; reglamentos del Departamento de Seguridad e Higiene pueden fijar límites inferiores."
  monetaryUnit := .none
  threshold := some {
    metric := "pounds"
    cutoff := 175
    isHeadcountNotFTE := false
    description := "Peso máximo de carga en transporte manual: 175 libras"
  }
  citesCT := []
}

/-- Art. 418.- Métodos de trabajo en el transporte manual. -/
def art418 : ArticleRecord := {
  id := "418"
  artNum := 418
  titulo := "Título IV"
  heading := "Métodos de trabajo en el transporte manual"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Para proteger la salud de todo trabajador empleado en transporte manual de cargas no ligeras, el empleador debe impartirle formación satisfactoria sobre métodos de trabajo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 419.- Aptitud física para trabajo en barco de pesca. -/
def art419 : ArticleRecord := {
  id := "419"
  artNum := 419
  titulo := "Título IV"
  heading := "Aptitud física para trabajo en barco de pesca"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Ninguna persona podrá ser empleada a bordo de un barco de pesca, en cualquier calidad, sin presentar certificado médico que pruebe su aptitud física para el trabajo marítimo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 420.- Contenido del certificado médico. -/
def art420 : ArticleRecord := {
  id := "420"
  artNum := 420
  titulo := "Título IV"
  heading := "Contenido del certificado médico"
  status := .vigente
  category := .riesgosTrabajo
  summary := "El certificado médico para pesca será expedido por facultativo del IESS tras examen minucioso, acreditando oído y vista satisfactorios y ausencia de enfermedades contagiosas a bordo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 421.- Validez del certificado médico. -/
def art421 : ArticleRecord := {
  id := "421"
  artNum := 421
  titulo := "Título IV"
  heading := "Validez del certificado médico"
  status := .vigente
  category := .riesgosTrabajo
  summary := "El certificado médico de pescadores dura 1 año para menores de 21 años y 2 años desde los 21 años; si expira durante una travesía, sigue válido hasta concluirla."
  monetaryUnit := .none
  threshold := some {
    metric := "age"
    cutoff := 21
    isHeadcountNotFTE := false
    description := "Validez certificado médico en pesca: 1 año si < 21 años, 2 años si >= 21 años"
  }
  citesCT := []
}

/-- Art. 422.- Gratuidad de los certificados. -/
def art422 : ArticleRecord := {
  id := "422"
  artNum := 422
  titulo := "Título IV"
  heading := "Gratuidad de los certificados"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Los exámenes médicos exigidos para trabajar a bordo de barcos de pesca no deberán ocasionar gasto alguno a los pescadores."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 423.- Limpiezas de canales y pozos negros. -/
def art423 : ArticleRecord := {
  id := "423"
  artNum := 423
  titulo := "Título IV"
  heading := "Limpiezas de canales y pozos negros"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Para la construcción, limpieza o cualquier trabajo en el interior de canales, pozos negros o espacios similares se procederá previamente a una ventilación eficaz."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 424.- Vestidos adecuados para trabajos peligrosos. -/
def art424 : ArticleRecord := {
  id := "424"
  artNum := 424
  titulo := "Título IV"
  heading := "Vestidos adecuados para trabajos peligrosos"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Los trabajadores que realicen labores peligrosas y en general todos aquellos que manejen maquinarias usarán vestidos adecuados."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 425.- Orden de paralización de máquinas. -/
def art425 : ArticleRecord := {
  id := "425"
  artNum := 425
  titulo := "Título IV"
  heading := "Orden de paralización de máquinas"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Si una máquina ofrece peligro, el operario avisa al empleador para repararla; si éste omite hacerlo, la autoridad del trabajo ordena su paralización en acta hasta comprobar su reparación."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 426.- Advertencia previa al funcionamiento de una máquina. -/
def art426 : ArticleRecord := {
  id := "426"
  artNum := 426
  titulo := "Título IV"
  heading := "Advertencia previa al funcionamiento de una máquina"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Antes de poner en marcha una máquina, los obreros serán advertidos por medio de una señal convenida de antemano y conocida por todos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 427.- Trabajadores que operen con electricidad. -/
def art427 : ArticleRecord := {
  id := "427"
  artNum := 427
  titulo := "Título IV"
  heading := "Trabajadores que operen con electricidad"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Los trabajadores que operen con electricidad serán aleccionados de sus peligros y provistos de aisladores y otros medios de protección."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 428.- Reglamentos sobre prevención de riesgos. -/
def art428 : ArticleRecord := {
  id := "428"
  artNum := 428
  titulo := "Título IV"
  heading := "Reglamentos sobre prevención de riesgos"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "La Dirección Regional del Trabajo dictará los reglamentos sobre mecanismos preventivos por industria y exigirá entretanto las medidas necesarias para salud y seguridad."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 429.- Provisión de suero antiofídico. -/
def art429 : ArticleRecord := {
  id := "429"
  artNum := 429
  titulo := "Título IV"
  heading := "Provisión de suero antiofídico"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Dueños o empresas con trabajos al aire libre en zonas tropicales o subtropicales deben disponer de al menos 6 dosis de suero antiofídico e instrumental para atender a trabajadores y sus familiares."
  monetaryUnit := .none
  threshold := some {
    metric := "doses"
    cutoff := 6
    isHeadcountNotFTE := false
    description := "Mínimo 6 dosis de suero antiofídico en trabajos al aire libre en zonas tropicales/subtropicales"
  }
  citesCT := []
}

/-- Art. 430.- Asistencia médica y farmacéutica. -/
def art430 : ArticleRecord := {
  id := "430"
  artNum := 430
  titulo := "Título IV"
  heading := "Asistencia médica y farmacéutica"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Todo empleador tendrá botiquín (Art. 365); con 25 o más trabajadores dispondrá de enfermería; con más de 100 trabajadores establecerá servicio médico permanente con personal y traslado al IESS."
  monetaryUnit := .none
  threshold := some {
    metric := "headcount"
    cutoff := 25
    isHeadcountNotFTE := true
    description := "Umbrales por cabezas: botiquín (>=1), local de enfermería (>=25), servicio médico permanente (>100)"
  }
  citesCT := ["365"]
}

/-- Art. 431.- Obligación de marcar el peso en fardos. -/
def art431 : ArticleRecord := {
  id := "431"
  artNum := 431
  titulo := "Título IV"
  heading := "Obligación de marcar el peso en fardos"
  status := .vigente
  category := .riesgosTrabajo
  summary := "El remitente o transportador por mar o vía navegable interior debe marcar de forma clara y duradera el peso bruto de todo fardo u objeto superior a 1000 kg (una tonelada métrica)."
  monetaryUnit := .none
  threshold := some {
    metric := "kilograms"
    cutoff := 1000
    isHeadcountNotFTE := false
    description := "Marcación obligatoria de peso bruto para fardos > 1000 kg en transporte marítimo o fluvial"
  }
  citesCT := []
}

/-- Art. 432.- Normas de prevención de riesgos dictadas por el IESS. -/
def art432 : ArticleRecord := {
  id := "432"
  artNum := 432
  titulo := "Título IV"
  heading := "Normas de prevención de riesgos dictadas por el IESS"
  status := .vigente
  category := .riesgosTrabajo
  summary := "En empresas sujetas al seguro de riesgos del trabajo deberán observarse también las normas sobre prevención de riesgos dictadas por el IESS."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 433.- Cooperación de los medios de comunicación colectiva. -/
def art433 : ArticleRecord := {
  id := "433"
  artNum := 433
  titulo := "Título IV"
  heading := "Cooperación de los medios de comunicación colectiva"
  status := .vigente
  category := .riesgosTrabajo
  summary := "La prensa, radio, cine, televisión y demás medios de comunicación colectiva deberán cooperar en la difusión relativa a higiene y seguridad en el trabajo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 434.- Reglamento de higiene y seguridad. -/
def art434 : ArticleRecord := {
  id := "434"
  artNum := 434
  titulo := "Título IV"
  heading := "Reglamento de higiene y seguridad"
  status := .vigente
  category := .riesgosTrabajo
  summary := "En todo medio colectivo y permanente de trabajo con más de 10 trabajadores, el empleador debe elaborar y someter a aprobación de la Dirección Regional un reglamento de higiene y seguridad, renovado cada 2 años."
  monetaryUnit := .none
  threshold := some {
    metric := "headcount"
    cutoff := 10
    isHeadcountNotFTE := true
    description := "Más de 10 trabajadores (>10, i.e. >=11) por cabezas exige reglamento de higiene y seguridad renovable cada 2 años"
  }
  citesCT := []
}

/-- Art. 435.- Atribuciones de la Dirección Regional del Trabajo. -/
def art435 : ArticleRecord := {
  id := "435"
  artNum := 435
  titulo := "Título IV"
  heading := "Atribuciones de la Dirección Regional del Trabajo"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "La Dirección Regional del Trabajo, por Seguridad e Higiene, vigila el cumplimiento preventivo, atiende reclamos, previene a remisos e impone multas del Art. 628 ante reincidencia o negligencia."
  monetaryUnit := .none
  threshold := none
  citesCT := ["628"]
}

/-- Art. 436.- Suspensión de labores y cierre de locales. -/
def art436 : ArticleRecord := {
  id := "436"
  artNum := 436
  titulo := "Título IV"
  heading := "Suspensión de labores y cierre de locales"
  status := .vigente
  category := .sancionMulta
  summary := "El Ministerio de Trabajo puede disponer suspensión de actividades o cierre de locales que afecten la salud, seguridad o higiene o contravengan medidas, previo dictamen del Jefe de Seguridad e Higiene."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 437.- Modificación de porcentajes. -/
def art437 : ArticleRecord := {
  id := "437"
  artNum := 437
  titulo := "Título IV"
  heading := "Modificación de porcentajes"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Los porcentajes establecidos en el cuadro valorativo del artículo siguiente podrán modificarse favorablemente al trabajador en la misma proporción en que lo fueren por el IESS."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 438.- Disminución de capacidad para el trabajo. -/
def art438 : ArticleRecord := {
  id := "438"
  artNum := 438
  titulo := "Título IV"
  heading := "Disminución de capacidad para el trabajo"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Cuadro valorativo oficial (236 numerales) de porcentajes de incapacidad: incluye reducción de 15% si el miembro es menos útil, aumento hasta 200% para músicos/mecanógrafos y brecha de edad 40 años en testículos."
  monetaryUnit := .none
  threshold := some {
    metric := "age"
    cutoff := 40
    isHeadcountNotFTE := false
    description := "Tabla de 236 rubros: reducción 15% miembro menos útil, aumento hasta 200% dedos músicos/mecanógrafos, quiebre 40 años en numerales 233-234"
  }
  citesCT := []
}

/-- Art. 439.- Deformaciones de carácter estético. -/
def art439 : ArticleRecord := {
  id := "439"
  artNum := 439
  titulo := "Título IV"
  heading := "Deformaciones de carácter estético"
  status := .vigente
  category := .riesgosTrabajo
  summary := "Las deformaciones puramente estéticas serán indemnizadas solo en el caso de que en alguna forma disminuyan la capacidad para el trabajo del lesionado, considerando su actividad."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-! ## Executable Legal Rules (Arts. 394–439 CT) -/

/-- Art. 394 CT: Unstipulated wage defaults to equal-service wage, floored at the legal minimum. -/
def rule_art394_defaultWageFloor (equalServiceWageCents legalMinCents : Cents) : Cents :=
  max equalServiceWageCents legalMinCents

/-- Art. 396 CT: Stipulated indemnity is valid iff it meets or exceeds the statutory floor. -/
def rule_art396_stipulatedIndemnityValid (statutoryFloor stipulatedCents : Cents) : Bool :=
  statutoryFloor ≤ stipulatedCents

/-- Art. 397 CT: Frozen nominal USD fine ($8 to $40) for omitting first aid at the workplace. -/
def rule_art397_firstAidFineCents (requestedDollars : Nat) : Cents :=
  (max 8 (min 40 requestedDollars)) * 100

/-- Art. 398 CT: +50% indemnity surcharge when employer violated prevention regulations. -/
def rule_art398_safetyViolationIndemnity
    (baseIndemnityCents : Cents) (employerViolatedPrevention : Bool) : Cents :=
  if employerViolatedPrevention then
    baseIndemnityCents + applyBps baseIndemnityCents 5000
  else
    baseIndemnityCents

/-- Art. 400 CT: Deduction for wage advances is capped at 10% (1000 bps) of total indemnity. -/
def rule_art400_maxWageAdvanceDeduction (indemnityCents wageAdvanceDebtCents : Cents) : Cents :=
  min wageAdvanceDebtCents (applyBps indemnityCents 1000)

def rule_art400_netIndemnityAfterAdvance (indemnityCents wageAdvanceDebtCents : Cents) : Cents :=
  indemnityCents - rule_art400_maxWageAdvanceDeduction indemnityCents wageAdvanceDebtCents

/-- Art. 402 CT: Inspector payment window (30–60 days) and ex officio judicial delay surcharges (+50% indemnity, 2× overdue pensions). -/
def rule_art402_inspectorDeadlineValid (days : Nat) : Bool :=
  30 ≤ days && days ≤ 60

def rule_art402_overdueJudicialTotal
    (indemnityCents overduePensionsCents : Cents) (paidWithinDeadline : Bool) : Cents :=
  if paidWithinDeadline then
    indemnityCents + overduePensionsCents
  else
    indemnityCents + applyBps indemnityCents 5000 + 2 * overduePensionsCents

/-- Art. 403 CT: 3-year prescription from accident or IESS medical report, subject to an absolute 4-year caducity cap from the event. -/
def rule_art403_claimTimely
    (yearsSinceEvent yearsSinceIessReport : Nat) (delayedManifestation : Bool) : Bool :=
  if 4 < yearsSinceEvent then
    false
  else if delayedManifestation then
    yearsSinceIessReport ≤ 3
  else
    yearsSinceEvent ≤ 3

/-- Art. 409 num. 3 CT: Central Commission review applies only when claim amount strictly exceeds US $200.00 (20000 cents). -/
def rule_art409_centralReviewEligible (claimCents : Cents) : Bool :=
  20000 < claimCents

/-- Art. 412 num. 5 CT: Worker refusal to obtain health card becomes just cause 30 days after notice. -/
def rule_art412_healthCardRefusalTerminationDays : Nat := 30

/-- Art. 415 CT: Scaffolds over 300 cm (3 m) high require guardrails of at least 90 cm on each side. -/
def rule_art415_scaffoldCompliant (scaffoldHeightCm guardRailCm : Nat) : Bool :=
  if scaffoldHeightCm ≤ 300 then true else 90 ≤ guardRailCm

/-- Art. 417 CT: Manual load transport by a single worker is capped at 175 pounds. -/
def rule_art417_manualLoadAllowed (loadPounds : Nat) : Bool :=
  loadPounds ≤ 175

/-- Art. 421 CT: Fishing vessel medical certificate validity is 1 year under age 21, 2 years at age 21+. -/
def rule_art421_fishingCertValidityYears (age : Nat) : Nat :=
  if age < 21 then 1 else 2

/-- Art. 429 CT: Tropical/subtropical outdoor worksites must hold at least 6 doses of antivenom. -/
def rule_art429_antivenomCompliant (isTropicalOutdoor : Bool) (dosesAvailable : Nat) : Bool :=
  if isTropicalOutdoor then 6 ≤ dosesAvailable else true

/-- Art. 430 CT: Raw headcount cliffs for infirmary (>= 25 workers) and permanent medical service (> 100 workers). -/
def rule_art430_requiresInfirmary (headcount : Nat) : Bool :=
  25 ≤ headcount

def rule_art430_requiresPermanentMedicalService (headcount : Nat) : Bool :=
  100 < headcount

/-- Art. 431 CT: Sea/inland-waterway cargo packages exceeding 1000 kg must have gross weight marked. -/
def rule_art431_mustMarkGrossWeight (weightKg : Nat) : Bool :=
  1000 < weightKg

/-- Art. 434 CT: Hygiene & safety regulation required when raw headcount > 10 workers; renewed every 2 years. -/
def rule_art434_requiresSafetyRegulation (headcount : Nat) : Bool :=
  10 < headcount

def rule_art434_renewalPeriodYears : Nat := 2

/-- Art. 438 (items 21 note & 140) CT: 15% indemnity reduction when the injured limb is the less useful one. -/
def rule_art438_lessUsefulLimbIndemnity
    (tableIndemnityCents : Cents) (isLessUsefulLimb : Bool) : Cents :=
  if isLessUsefulLimb then
    tableIndemnityCents - applyBps tableIndemnityCents 1500
  else
    tableIndemnityCents

/--
Art. 438 (items 183–190, "Cuando sí se requiere" column) CT: Disability % by remaining visual
acuity expressed in hundredths (`5` = 0.05, `10` = 0.1, `20` = 0.2, `30` = 0.3, `50` = 0.5,
`60` = 0.6, `70` = 0.7), using upper bound of range where applicable. Notice the official table's
non-monotonicity between `0.5` (10%) and `0.6` (15%).
-/
def rule_art438_visualAcuityRequiredJobPct (acuityHundredths : Nat) : Nat :=
  if acuityHundredths = 0 then 35
  else if acuityHundredths ≤ 5 then 30
  else if acuityHundredths ≤ 10 then 30
  else if acuityHundredths ≤ 20 then 20
  else if acuityHundredths ≤ 30 then 15
  else if acuityHundredths ≤ 50 then 10
  else if acuityHundredths ≤ 60 then 15
  else 0

/--
Art. 438 (items 233–234) CT: Loss of both testicles grants 90% if `age < 40` (`menores de 40`)
and 20%–60% if `age > 40` (`mayores de 40`), leaving exact `age = 40` unaddressed by literal text.
-/
def rule_art438_bilateralTesticlesPctRange (age : Nat) : Option (Nat × Nat) :=
  if age < 40 then some (90, 90)
  else if 40 < age then some (20, 60)
  else none

/-- Art. 439 CT: Purely aesthetic disfigurement is indemnifiable only if it reduces work capacity. -/
def rule_art439_aestheticIndemnifiable (reducesWorkCapacity : Bool) : Bool :=
  reducesWorkCapacity

/-- Complete ordered list of all 46 articles in Título IV, Parte 2 (Arts. 394–439). -/
def articles : List ArticleRecord :=
  [ art394, art395, art396, art397, art398, art399, art400, art401, art402, art403
  , art404, art405, art406, art407, art408, art409, art410, art411, art412, art413
  , art414, art415, art416, art417, art418, art419, art420, art421, art422, art423
  , art424, art425, art426, art427, art428, art429, art430, art431, art432, art433
  , art434, art435, art436, art437, art438, art439
  ]

/-! ## Verified Theorems -/

theorem count_exact : articles.length = 46 := by decide

theorem unique_ids : hasUniqueIds articles = true := by decide

theorem all_active_and_structural_audits :
    (activeArticles articles).length = 46 ∧
    (derogatedArticles articles).length = 0 ∧
    headcountCliffArticles articles = [art430, art434] ∧
    legacyNominalArticles articles = [art397, art409] := by decide

/--
Art. 397 CT Frozen Nominal Fine Theorem: Omitting workplace first aid carries a fixed fine of
$8.00–$40.00 (800–4,000 cents), strictly below 10% of the 2026 SBU ($482.00 = 48,200 cents).
-/
theorem art397_first_aid_fine_bounded_at_40_usd (d : Nat) :
    800 ≤ rule_art397_firstAidFineCents d ∧
    rule_art397_firstAidFineCents d ≤ 4000 ∧
    rule_art397_firstAidFineCents d * 10 < dollars 482 := by
  unfold rule_art397_firstAidFineCents dollars
  have h1 : 8 ≤ max 8 (min 40 d) := Nat.le_max_left 8 _
  have h2 : max 8 (min 40 d) ≤ 40 := Nat.max_le.mpr ⟨by decide, Nat.min_le_left 40 d⟩
  refine ⟨?_, ?_, ?_⟩
  · exact Nat.le_trans (by decide : 800 ≤ 8 * 100) (Nat.mul_le_mul_right 100 h1)
  · exact Nat.le_trans (Nat.mul_le_mul_right 100 h2) (by decide : 40 * 100 ≤ 4000)
  · exact Nat.lt_of_le_of_lt
      (Nat.mul_le_mul_right 10 (Nat.mul_le_mul_right 100 h2))
      (by decide : 40 * 100 * 10 < 482 * 100)

/--
Art. 400 CT Advance Deduction Cap Theorem: Employer offset for salary advances never exceeds
10% (`applyBps indemnity 1000`) of the worker's indemnity.
-/
theorem art400_deduction_never_exceeds_10pct (indemnity debt : Cents) :
    rule_art400_maxWageAdvanceDeduction indemnity debt ≤ applyBps indemnity 1000 := by
  unfold rule_art400_maxWageAdvanceDeduction
  exact Nat.min_le_right debt _

/--
Art. 402 CT Judicial Delay Surcharge Theorem: Missing the inspector's 30–60 day payment window
strictly increases the employer's total liability whenever either indemnity (≥ $1) or overdue
pensions (> 0) are positive.
-/
theorem art402_overdue_payment_strictly_higher
    {indemnity pensions : Cents} (h : 100 ≤ indemnity ∨ 0 < pensions) :
    rule_art402_overdueJudicialTotal indemnity pensions true <
    rule_art402_overdueJudicialTotal indemnity pensions false := by
  unfold rule_art402_overdueJudicialTotal applyBps
  dsimp [Cents] at h ⊢
  rcases h with h1 | h2 <;> omega

/--
Art. 403 CT Absolute 4-Year Caducity Theorem: Even when injury consequences manifest late and an
IESS medical report is recent (`yearsSinceIessReport = 0`), claims filed more than 4 years after
the accident (`4 < yearsSinceEvent`) are unconditionally barred.
-/
theorem art403_four_year_caducity_bars_delayed_claim
    {yearsSinceEvent yearsSinceIessReport : Nat} (h : 4 < yearsSinceEvent) :
    rule_art403_claimTimely yearsSinceEvent yearsSinceIessReport true = false := by
  unfold rule_art403_claimTimely
  simp [h]

/--
Arts. 430 & 434 CT Headcount-Not-FTE Cliff Theorem: Adding a single head flips statutory
duties at `10 → 11` (safety regulation), `24 → 25` (infirmary), and `100 → 101` (permanent
medical service), independent of FTE hours worked.
-/
theorem arts430_434_headcount_cliffs :
    (rule_art434_requiresSafetyRegulation 10 = false ∧
     rule_art434_requiresSafetyRegulation 11 = true) ∧
    (rule_art430_requiresInfirmary 24 = false ∧
     rule_art430_requiresInfirmary 25 = true) ∧
    (rule_art430_requiresPermanentMedicalService 100 = false ∧
     rule_art430_requiresPermanentMedicalService 101 = true) := by decide

/--
Art. 438 (Items 233–234 & 188–189) CT Statutory Anomalies Theorem:
1. Bilateral testicle loss drops from 90% (`age = 39`) to `none` at `age = 40` (unaddressed literal
   boundary gap between *menores* and *mayores de 40*) and to 20%–60% at `age = 41`.
2. For jobs requiring visual acuity, the official table is non-monotonic: better vision (`0.60`
   vs `0.50`) paradoxically receives a higher disability percentage (`15% > 10%`).
-/
theorem art438_table_gap_and_non_monotonicity :
    rule_art438_bilateralTesticlesPctRange 39 = some (90, 90) ∧
    rule_art438_bilateralTesticlesPctRange 40 = none ∧
    rule_art438_bilateralTesticlesPctRange 41 = some (20, 60) ∧
    rule_art438_visualAcuityRequiredJobPct 50 < rule_art438_visualAcuityRequiredJobPct 60 := by decide

end EcuadorLaborLaw.Corpus.TituloIV_Part2
