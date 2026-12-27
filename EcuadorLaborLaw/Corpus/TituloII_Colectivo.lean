import EcuadorLaborLaw.Corpus.Schema

/-!
# Código del Trabajo — Título II: Del Contrato Colectivo de Trabajo (Arts. 220–261)

Line-by-line formalization of Articles 220 through 261 of Ecuador's *Código del Trabajo*
(Codificación No. 2005-017, updated through Suplemento del Registro Oficial No. 286, 18-V-2026).
Covers:
- Capítulo I: De la naturaleza, de la forma y de los efectos del contrato colectivo (Arts. 220–247, incl. Art. innumerado de 2017)
- Capítulo II: De la revisión, de la terminación y del incumplimiento del contrato colectivo (Arts. 248–251)
- Capítulo III: Del contrato colectivo obligatorio (Arts. 252–261)

100% pure law — zero exogenous economic models.
-/

namespace EcuadorLaborLaw.Corpus.TituloII_Colectivo

/-- Art. 220.- Contrato colectivo. -/
def art220 : ArticleRecord := {
  id := "220"
  artNum := 220
  titulo := "Título II"
  heading := "Contrato colectivo"
  status := .reformado "Ley s/n, Art. 36 (R.O. 483-3S, 20-IV-2015)"
  category := .definicion
  summary := "Convenio entre empleadores y asociaciones de trabajadores que fija bases para futuros contratos individuales; ampara a todos los trabajadores de la empresa, sindicalizados o no, sin discriminación."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 221.- Asociación con la que debe celebrarse el contrato colectivo. -/
def art221 : ArticleRecord := {
  id := "221"
  artNum := 221
  titulo := "Título II"
  heading := "Asociación con la que debe celebrarse el contrato colectivo"
  status := .vigente
  category := .colectivoHuelga
  summary := "En sector privado se celebra con el comité de empresa o asociación mayoritaria (>50%); en sector público o finalidad social con comité central único (>50%, máx. 15 representantes principales)."
  monetaryUnit := .none
  threshold := some {
    metric := "percent_workers_and_max_reps"
    cutoff := 50
    isHeadcountNotFTE := true
    description := "Más del 50% de los trabajadores de la empresa o institución (conteo por cabezas); máx. 15 representantes principales y suplentes en sector público o finalidad social."
  }
  citesCT := []
}

/-- Art. 222.- Justificación de la capacidad para contratar. -/
def art222 : ArticleRecord := {
  id := "222"
  artNum := 222
  titulo := "Título II"
  heading := "Justificación de la capacidad para contratar"
  status := .vigente
  category := .colectivoHuelga
  summary := "Los representantes de los trabajadores justifican su capacidad mediante estatutos y nombramiento legalmente conferido; los empleadores la justifican conforme al derecho común."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 223.- Presentación del proyecto de contrato colectivo. -/
def art223 : ArticleRecord := {
  id := "223"
  artNum := 223
  titulo := "Título II"
  heading := "Presentación del proyecto de contrato colectivo"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Las asociaciones facultadas presentan el proyecto ante el inspector del trabajo respectivo, quien dispondrá notificarlo al empleador o representante en el término de 48 horas."
  monetaryUnit := .none
  threshold := some {
    metric := "hours"
    cutoff := 48
    isHeadcountNotFTE := false
    description := "Término de 48 horas para que el inspector del trabajo disponga la notificación del proyecto al empleador."
  }
  citesCT := []
}

/-- Art. 224.- Negociación del contrato colectivo. -/
def art224 : ArticleRecord := {
  id := "224"
  artNum := 224
  titulo := "Título II"
  heading := "Negociación del contrato colectivo"
  status := .reformado "Ley s/n, Art. 59 (R.O. 483-3S, 20-IV-2015)"
  category := .colectivoHuelga
  summary := "Negociación inicia a los 15 días de notificado y concluye en máx. 30 días (prorrogable por acuerdo). Sector público sujeto a Mandatos 2, 4 y 8, tope de beneficios y cálculo de horas extras sobre 240h/mes."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 30
    isHeadcountNotFTE := false
    description := "Espera de 15 días para iniciar negociación y plazo máximo de 30 días para concluirla; cálculo de horas suplementarias/extraordinarias sobre 240 horas mensuales en sector público."
  }
  citesCT := ["65"]
}

/-- Art. 225.- Trámite obligatorio ante el Tribunal de Conciliación y Arbitraje. -/
def art225 : ArticleRecord := {
  id := "225"
  artNum := 225
  titulo := "Título II"
  heading := "Trámite obligatorio ante el Tribunal de Conciliación y Arbitraje"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Vencidos los plazos de negociación sin acuerdo total, el asunto pasa obligatoriamente al Tribunal de Conciliación y Arbitraje (Art. 474), que resolverá exclusivamente los puntos en desacuerdo."
  monetaryUnit := .none
  threshold := none
  citesCT := ["474"]
}

/-- Art. 226.- Contenido de la reclamación. -/
def art226 : ArticleRecord := {
  id := "226"
  artNum := 226
  titulo := "Título II"
  heading := "Contenido de la reclamación"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "La reclamación contendrá autoridad, credenciales, requerido, fundamentos con cláusulas acordadas y no convenidas, vocales principales/suplentes, domicilio legal y pruebas instrumentales."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 227.- Término para contestar. -/
def art227 : ArticleRecord := {
  id := "227"
  artNum := 227
  titulo := "Título II"
  heading := "Término para contestar"
  status := .vigente
  category := .prescripcionPlazo
  summary := "Recibida la reclamación, el Director Regional del Trabajo dispondrá dentro de las 24 horas siguientes notificar al requerido concediéndole 3 días para contestar."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "24 horas para ordenar la notificación y término de 3 días para contestar la reclamación."
  }
  citesCT := []
}

/-- Art. 228.- Contestación a la reclamación. -/
def art228 : ArticleRecord := {
  id := "228"
  artNum := 228
  titulo := "Título II"
  heading := "Contestación a la reclamación"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "La contestación expresará autoridad, admisión o negación categórica de pretensiones, excepciones, designación y aceptación de vocales, domicilio legal, pruebas instrumentales y representación."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 229.- Contestación totalmente favorable. -/
def art229 : ArticleRecord := {
  id := "229"
  artNum := 229
  titulo := "Título II"
  heading := "Contestación totalmente favorable"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Si la contestación fuere totalmente favorable a las reclamaciones y propuestas, el Presidente del Tribunal de Conciliación y Arbitraje convocará a las partes para suscribir el contrato colectivo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 230.- Audiencia de conciliación. -/
def art230 : ArticleRecord := {
  id := "230"
  artNum := 230
  titulo := "Título II"
  heading := "Audiencia de conciliación"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Sin contestación o siendo negativa o parcial, el Presidente del Tribunal convoca a audiencia de conciliación dentro de las 48 horas subsiguientes conforme a los Arts. 476, 477 y 478."
  monetaryUnit := .none
  threshold := some {
    metric := "hours"
    cutoff := 48
    isHeadcountNotFTE := false
    description := "Audiencia de conciliación debe llevarse a cabo dentro de las 48 horas subsiguientes."
  }
  citesCT := ["476", "477", "478"]
}

/-- Art. 231.- Término de indagaciones y resolución. -/
def art231 : ArticleRecord := {
  id := "231"
  artNum := 231
  titulo := "Título II"
  heading := "Término de indagaciones y resolución"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Sin conciliación se abre término de 6 días para indagaciones y 3 días para resolver; la resolución causa ejecutoria, con aclaración o ampliación pedida en 2 días y resuelta en otros 2 días."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 6
    isHeadcountNotFTE := false
    description := "6 días de indagaciones, 3 días para resolver, y 2 días para pedir y 2 días para resolver aclaración o ampliación."
  }
  citesCT := []
}

/-- Art. 232.- Efectos del contrato colectivo. -/
def art232 : ArticleRecord := {
  id := "232"
  artNum := 232
  titulo := "Título II"
  heading := "Efectos del contrato colectivo"
  status := .vigente
  category := .colectivoHuelga
  summary := "La contestación totalmente afirmativa, el acuerdo obtenido en audiencia de conciliación y la resolución del Tribunal tendrán los mismos efectos obligatorios del contrato colectivo de trabajo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 233.- Prohibición de despido de trabajadores. -/
def art233 : ArticleRecord := {
  id := "233"
  artNum := 233
  titulo := "Título II"
  heading := "Prohibición de despido de trabajadores"
  status := .reformado "Ley s/n, Art. 37 (R.O. 483-3S, 20-IV-2015)"
  category := .prohibicionEmpleador
  summary := "Presentado el proyecto de contrato colectivo, se prohíbe despedir trabajadores estables o permanentes durante los trámites; la infracción obliga a indemnizar con 12 meses de sueldo más demás indemnizaciones."
  monetaryUnit := .wageMultiple 120000
  threshold := some {
    metric := "months_wage"
    cutoff := 12
    isHeadcountNotFTE := false
    description := "Indemnización especial equivalente a 12 meses de sueldo o salario, sin perjuicio de otras indemnizaciones; impide además presentar pliego de peticiones sobre temas en negociación."
  }
  citesCT := []
}

/-- Art. 234.- Archivo del pliego de peticiones. -/
def art234 : ArticleRecord := {
  id := "234"
  artNum := 234
  titulo := "Título II"
  heading := "Archivo del pliego de peticiones"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Si durante la vigencia del contrato colectivo se presentaren pliegos de peticiones sobre asuntos contemplados en el contrato vigente, la autoridad laboral ordenará su inmediato archivo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 235.- Declaratoria de huelga. -/
def art235 : ArticleRecord := {
  id := "235"
  artNum := 235
  titulo := "Título II"
  heading := "Declaratoria de huelga"
  status := .vigente
  category := .colectivoHuelga
  summary := "Presentado y debidamente notificado el proyecto de revisión del contrato colectivo, los trabajadores podrán declarar la huelga si el empleador despidiere a uno o más trabajadores."
  monetaryUnit := .none
  threshold := some {
    metric := "dismissed_workers"
    cutoff := 1
    isHeadcountNotFTE := true
    description := "El despido de 1 o más trabajadores tras notificar el proyecto de revisión habilita la declaratoria de huelga."
  }
  citesCT := []
}

/-- Art. 236.- Formalidades del contrato colectivo. -/
def art236 : ArticleRecord := {
  id := "236"
  artNum := 236
  titulo := "Título II"
  heading := "Formalidades del contrato colectivo"
  status := .vigente
  category := .colectivoHuelga
  summary := "Debe celebrarse por escrito ante el Director Regional del Trabajo (o inspector del ramo a falta de este) y extenderse por triplicado bajo pena de nulidad: un ejemplar para cada parte y otro para la autoridad."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 237.- Contenido del contrato colectivo. -/
def art237 : ArticleRecord := {
  id := "237"
  artNum := 237
  titulo := "Título II"
  heading := "Contenido del contrato colectivo"
  status := .vigente
  category := .colectivoHuelga
  summary := "Fijará las horas de trabajo, monto de remuneraciones, intensidad y calidad del trabajo, descansos y vacaciones, subsidio familiar y demás condiciones estipuladas por las partes."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 238.- Ámbito del contrato colectivo. -/
def art238 : ArticleRecord := {
  id := "238"
  artNum := 238
  titulo := "Título II"
  heading := "Ámbito del contrato colectivo"
  status := .vigente
  category := .colectivoHuelga
  summary := "Indicará también la empresa o empresas, establecimientos o dependencias que comprenda y la circunscripción territorial en que haya de aplicarse."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 239.- Duración del contrato colectivo. -/
def art239 : ArticleRecord := {
  id := "239"
  artNum := 239
  titulo := "Título II"
  heading := "Duración del contrato colectivo"
  status := .vigente
  category := .colectivoHuelga
  summary := "El contrato colectivo puede celebrarse por tiempo indefinido, por tiempo fijo, o por el tiempo de duración de una empresa o de una obra determinada."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 240.- Determinación del número de trabajadores. -/
def art240 : ArticleRecord := {
  id := "240"
  artNum := 240
  titulo := "Título II"
  heading := "Determinación del número de trabajadores"
  status := .vigente
  category := .colectivoHuelga
  summary := "En todo contrato colectivo se fijará el número de trabajadores miembros del comité de empresa o asociación contratante y el número total de trabajadores al servicio del empleador al celebrarse."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 241.- Suspensión temporal de los contratos colectivos. -/
def art241 : ArticleRecord := {
  id := "241"
  artNum := 241
  titulo := "Título II"
  heading := "Suspensión temporal de los contratos colectivos"
  status := .vigente
  category := .colectivoHuelga
  summary := "Estipularán si pueden suspenderse temporalmente por causas imprevistas no imputables al empleador (falta de materiales, energía o huelgas parciales), fijando duración máxima y si cesa la remuneración."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 242.- Acciones provenientes del contrato colectivo. -/
def art242 : ArticleRecord := {
  id := "242"
  artNum := 242
  titulo := "Título II"
  heading := "Acciones provenientes del contrato colectivo"
  status := .vigente
  category := .colectivoHuelga
  summary := "Las asociaciones parte de un contrato colectivo podrán ejercitar en su propio nombre las acciones provenientes del contrato, sin perjuicio de las acciones personales de cada trabajador."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 243.- Disolución de la asociación de trabajadores. -/
def art243 : ArticleRecord := {
  id := "243"
  artNum := 243
  titulo := "Título II"
  heading := "Disolución de la asociación de trabajadores"
  status := .vigente
  category := .colectivoHuelga
  summary := "En caso de disolución de la asociación de trabajadores parte de un contrato colectivo, los asociados continuarán prestando sus servicios en las condiciones fijadas en dicho contrato."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 244.- Preeminencia del contrato colectivo. -/
def art244 : ArticleRecord := {
  id := "244"
  artNum := 244
  titulo := "Título II"
  heading := "Preeminencia del contrato colectivo"
  status := .vigente
  category := .colectivoHuelga
  summary := "Las condiciones del contrato colectivo se entienden incorporadas a los contratos individuales y prevalecen sobre las estipulaciones individuales que las contravengan."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 245.- Representantes de las asociaciones de trabajadores. -/
def art245 : ArticleRecord := {
  id := "245"
  artNum := 245
  titulo := "Título II"
  heading := "Representantes de las asociaciones de trabajadores"
  status := .vigente
  category := .colectivoHuelga
  summary := "En los contratos colectivos solo podrán intervenir como representantes de las asociaciones de trabajadores personas mayores de dieciocho años."
  monetaryUnit := .none
  threshold := some {
    metric := "age_years"
    cutoff := 18
    isHeadcountNotFTE := false
    description := "Edad mínima de 18 años para actuar como representante de asociaciones de trabajadores en contratos colectivos."
  }
  citesCT := []
}

/-- Art. 246.- Efectos de la nulidad de los contratos. -/
def art246 : ArticleRecord := {
  id := "246"
  artNum := 246
  titulo := "Título II"
  heading := "Efectos de la nulidad de los contratos"
  status := .vigente
  category := .colectivoHuelga
  summary := "La nulidad de los contratos colectivos de trabajo surtirá los mismos efectos señalados por el Art. 40 del Código del Trabajo para los contratos individuales."
  monetaryUnit := .none
  threshold := none
  citesCT := ["40"]
}

/-- Art. 247.- Límite del amparo de los contratos colectivos (incluye innumerado R.O. 1008-S, 19-V-2017). -/
def art247 : ArticleRecord := {
  id := "247"
  artNum := 247
  titulo := "Título II"
  heading := "Límite del amparo de los contratos colectivos"
  status := .reformado "Ley s/n, Art. 22 (R.O. 1008-S, 19-V-2017): agrega artículo innumerado sobre contratación colectiva en el sector público"
  category := .colectivoHuelga
  summary := "Excluye a directivos y administrativos de entidades con finalidad social o fondos públicos; innumerado de 2017 limita contratación colectiva pública a trabajadores previos al 21-XII-2015 sin cambio de régimen."
  monetaryUnit := .none
  threshold := some {
    metric := "cutoff_date_yyyymmdd"
    cutoff := 20151221
    isHeadcountNotFTE := false
    description := "Corte temporal del 21-XII-2015 (R.O.S. 653): innumerado agregado en 2017 restringe contratación colectiva en el sector público a trabajadores previos a esa fecha sin cambio de régimen."
  }
  citesCT := []
}

/-- Art. 248.- Revisabilidad de los contratos colectivos. -/
def art248 : ArticleRecord := {
  id := "248"
  artNum := 248
  titulo := "Título II"
  heading := "Revisabilidad de los contratos colectivos"
  status := .vigente
  category := .colectivoHuelga
  summary := "Revisable al fin del plazo o cada 2 años por >50% de trabajadores afectados, solicitada >=60 días antes; sin acuerdo resuelve la Dirección Regional y la revisión con indemnizaciones superiores excluye Art. 233."
  monetaryUnit := .none
  threshold := some {
    metric := "days_and_percent"
    cutoff := 60
    isHeadcountNotFTE := true
    description := "Revisión cada 2 años (o al vencimiento) con aviso >=60 días antes y respaldo de >50% de trabajadores afectados (por cabezas); excluye Art. 233 si estipula indemnizaciones superiores."
  }
  citesCT := ["233"]
}

/-- Art. 249.- Facultad del empleador. -/
def art249 : ArticleRecord := {
  id := "249"
  artNum := 249
  titulo := "Título II"
  heading := "Facultad del empleador"
  status := .vigente
  category := .colectivoHuelga
  summary := "Una vez revisado el contrato colectivo, si alguno de los empleadores no aceptare la reforma, podrá separarse, quedando obligado a celebrar contrato colectivo con sus trabajadores."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 250.- Causales de terminación de los contratos colectivos. -/
def art250 : ArticleRecord := {
  id := "250"
  artNum := 250
  titulo := "Título II"
  heading := "Causales de terminación de los contratos colectivos"
  status := .vigente
  category := .colectivoHuelga
  summary := "Terminan por las causales 1, 2, 3, 4 y 6 del Art. 169 y por disolución o extinción de la asociación contratante cuando no se constituya otra que asuma el contrato."
  monetaryUnit := .none
  threshold := none
  citesCT := ["169"]
}

/-- Art. 251.- Efectos del incumplimiento del contrato colectivo. -/
def art251 : ArticleRecord := {
  id := "251"
  artNum := 251
  titulo := "Título II"
  heading := "Efectos del incumplimiento del contrato colectivo"
  status := .vigente
  category := .colectivoHuelga
  summary := "Ante incumplimiento rige lo convenido; en silencio, la parte cumplida podrá optar entre dar por terminado el contrato o exigir su cumplimiento, en ambos casos con indemnización de perjuicios."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 252.- Obligatoriedad del contrato colectivo. -/
def art252 : ArticleRecord := {
  id := "252"
  artNum := 252
  titulo := "Título II"
  heading := "Obligatoriedad del contrato colectivo"
  status := .vigente
  category := .colectivoHuelga
  summary := "El contrato celebrado por las dos terceras partes de empleadores y de trabajadores organizados de una rama industrial y provincia será obligatorio para toda la rama y provincia mediante Decreto Ejecutivo."
  monetaryUnit := .none
  threshold := some {
    metric := "supermajority_two_thirds"
    cutoff := 6667
    isHeadcountNotFTE := true
    description := "Dos terceras partes (2/3) tanto de empleadores como de trabajadores organizados de la misma rama industrial y provincia."
  }
  citesCT := []
}

/-- Art. 253.- Petición de obligatoriedad de un contrato. -/
def art253 : ArticleRecord := {
  id := "253"
  artNum := 253
  titulo := "Título II"
  heading := "Petición de obligatoriedad de un contrato"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Quienes cumplan la mayoría de 2/3 solicitan al Ministro la obligatoriedad; verificada por la Dirección Regional del Trabajo, se publica en periódico provincial o por carteles durante 3 días."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "Publicación en periódico provincial o por carteles fijados durante 3 días en la capital de la provincia."
  }
  citesCT := []
}

/-- Art. 254.- Oposición a la obligatoriedad del contrato. -/
def art254 : ArticleRecord := {
  id := "254"
  artNum := 254
  titulo := "Título II"
  heading := "Oposición a la obligatoriedad del contrato"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Dentro de los 15 días siguientes a la publicación, cualquier empresario, trabajador o grupo de la misma industria y provincia podrá presentar oposición motivada ante el inspector del trabajo (Art. 256)."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 15
    isHeadcountNotFTE := false
    description := "Plazo de 15 días siguientes a la publicación de la solicitud para presentar oposición motivada."
  }
  citesCT := ["256"]
}

/-- Art. 255.- Declaratoria de obligatoriedad. -/
def art255 : ArticleRecord := {
  id := "255"
  artNum := 255
  titulo := "Título II"
  heading := "Declaratoria de obligatoriedad"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Transcurrido el término de 15 días sin haberse presentado oposición, el contrato colectivo será declarado obligatorio mediante decreto ejecutivo en cuanto no se oponga a leyes de orden público."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 15
    isHeadcountNotFTE := false
    description := "Término de 15 días sin oposición habilita la declaratoria de obligatoriedad mediante decreto ejecutivo."
  }
  citesCT := []
}

/-- Art. 256.- Trámite de la oposición. -/
def art256 : ArticleRecord := {
  id := "256"
  artNum := 256
  titulo := "Título II"
  heading := "Trámite de la oposición"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "La Dirección Regional del Trabajo conoce la oposición en audiencia con opositores y signatarios y dictamina ante el Ministro; si carece de fundamento, el Presidente expide el decreto de obligatoriedad."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 257.- Aplicación del contrato. -/
def art257 : ArticleRecord := {
  id := "257"
  artNum := 257
  titulo := "Título II"
  heading := "Aplicación del contrato"
  status := .vigente
  category := .colectivoHuelga
  summary := "El contrato declarado obligatorio se aplica pese a cualquier estipulación en contrario de contratos individuales o colectivos de la empresa, salvo puntos más favorables al trabajador."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 258.- Fijación del plazo de vigencia. -/
def art258 : ArticleRecord := {
  id := "258"
  artNum := 258
  titulo := "Título II"
  heading := "Fijación del plazo de vigencia"
  status := .vigente
  category := .prescripcionPlazo
  summary := "El Presidente fija la vigencia del contrato obligatorio hasta por 2 años; se prorroga por igual tiempo si antes de 3 meses de expirar la mayoría de 2/3 (Art. 252) no expresa voluntad de terminarlo."
  monetaryUnit := .none
  threshold := some {
    metric := "years_and_notice_months"
    cutoff := 2
    isHeadcountNotFTE := false
    description := "Vigencia máxima de 2 años y prórroga automática por igual período si no media denuncia de la mayoría (Art. 252) al menos 3 meses antes del vencimiento."
  }
  citesCT := ["252"]
}

/-- Art. 259.- Revisión del contrato. -/
def art259 : ArticleRecord := {
  id := "259"
  artNum := 259
  titulo := "Título II"
  heading := "Revisión del contrato"
  status := .vigente
  category := .colectivoHuelga
  summary := "Dentro del plazo de 3 meses previo a la expiración y en cualquier tiempo por condiciones económicas justificadas, podrá revisarse el contrato obligatorio a pedido de las dos terceras partes del Art. 252."
  monetaryUnit := .none
  threshold := some {
    metric := "months_and_supermajority"
    cutoff := 3
    isHeadcountNotFTE := true
    description := "Revisión dentro de los 3 meses previos al vencimiento o en cualquier tiempo por causas económicas, a solicitud de 2/3 de empleadores y trabajadores (Art. 252)."
  }
  citesCT := ["252"]
}

/-- Art. 260.- Fin del contrato colectivo obligatorio. -/
def art260 : ArticleRecord := {
  id := "260"
  artNum := 260
  titulo := "Título II"
  heading := "Fin del contrato colectivo obligatorio"
  status := .vigente
  category := .colectivoHuelga
  summary := "La falta de nuevo acuerdo de esa mayoría pone fin a la vigencia del contrato colectivo obligatorio y deja en libertad a empleadores y trabajadores para concertar condiciones en cada empresa."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 261.- Acción de daños y perjuicios. -/
def art261 : ArticleRecord := {
  id := "261"
  artNum := 261
  titulo := "Título II"
  heading := "Acción de daños y perjuicios"
  status := .vigente
  category := .colectivoHuelga
  summary := "El incumplimiento del contrato colectivo obligatorio da acción de daños y perjuicios ejercitable por asociaciones, trabajadores y empleadores contra las asociaciones parte, sus miembros y entidades obligadas."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-! ## Executable Pure-Law Rules (Título II: Contrato Colectivo) -/

/-- Art. 220 CT: A collective contract covers all workers of the entity/company regardless of unionization. -/
def rule_art220_coveredByCollectiveContract (isWorkerOfEntity isUnionized : Bool) : Bool :=
  let _ := isUnionized
  isWorkerOfEntity

/-- Art. 221 CT: Legitimate bargaining agent and representation rules (private vs. public/social-purpose). -/
def rule_art221_bargainingAgentValid
    (isPublicOrSocial hasComiteEmpresa isLargestAssoc : Bool)
    (affiliatedWorkers totalWorkers principalReps : Nat) : Bool :=
  if totalWorkers = 0 then
    false
  else if isPublicOrSocial then
    (2 * affiliatedWorkers > totalWorkers) && (principalReps ≤ 15)
  else if hasComiteEmpresa then
    true
  else
    isLargestAssoc && (2 * affiliatedWorkers > totalWorkers)

/-- Art. 223 & Art. 224 CT: Statutory bargaining window (48h notification, 15d wait, 30d + agreed extension). -/
def rule_art224_negotiationDeadlineDays (agreedExtensionDays : Nat) : Nat :=
  15 + 30 + agreedExtensionDays

/-- Art. 224 num. 5 CT: Public-sector overtime hourly base MUST use 240 monthly hours (no lower divisor). -/
def rule_art224_publicOvertimeHourlyBaseCents (monthlyWageCents : Cents) : Cents :=
  monthlyWageCents / 240

/-- Art. 227, 230 & 231 CT: Total statutory days before Tribunal (1d notify + 3d answer + 2d hearing + 6d inquiry + 3d ruling). -/
def rule_art231_tribunalTimelineDays (withClarification : Bool) : Nat :=
  1 + 3 + 2 + 6 + 3 + (if withClarification then 2 + 2 else 0)

/-- Art. 233 CT: Special indemnity (12 months salary) plus other statutory/contractual indemnities for dismissal during negotiation. -/
def rule_art233_dismissalDuringNegotiationIndemnity
    (isStableOrPermanent : Bool) (monthlyWageCents otherIndemnityCents : Cents) : Cents :=
  if isStableOrPermanent then
    12 * monthlyWageCents + otherIndemnityCents
  else
    otherIndemnityCents

/-- Art. 235 CT: Dismissing 1 or more workers after notification of a revision draft entitles workers to strike. -/
def rule_art235_strikeAllowedOnRevisionDismissal
    (revisionDraftNotified : Bool) (dismissedWorkersCount : Nat) : Bool :=
  revisionDraftNotified && (dismissedWorkersCount ≥ 1)

/-- Art. 236 CT: Collective contract formal validity requires writing before Director/Inspector in triplicate. -/
def rule_art236_formallyValid (isWritten beforeAuthorizedAuthority : Bool) (copies : Nat) : Bool :=
  isWritten && beforeAuthorizedAuthority && (copies ≥ 3)

/-- Art. 244 & Art. 257 CT: Collective/mandatory floor prevails over less favorable individual clauses. -/
def rule_art244_effectiveEntitlement (collectiveOrMandatoryFloor individualClause : Cents) : Cents :=
  max collectiveOrMandatoryFloor individualClause

/-- Art. 245 CT: Worker representatives in collective bargaining must be at least 18 years old. -/
def rule_art245_representativeAgeValid (ageYears : Nat) : Bool :=
  ageYears ≥ 18

/-- Art. 247 CT (incl. 2017 unnumbered clause): Exclusion of public-sector executives and post-21-XII-2015 hires. -/
def rule_art247_publicCollectiveProtected
    (isDirectiveOrAdmin isPublicOrSocial hadPublicWorkerStatusBefore20151221 unchangedRegime : Bool) : Bool :=
  if isPublicOrSocial then
    (!isDirectiveOrAdmin) && hadPublicWorkerStatusBefore20151221 && unchangedRegime
  else
    true

/-- Art. 248 CT: Revision request eligibility (>50% affected workers, filed at least 60 days before expiry). -/
def rule_art248_revisionEligible
    (affectedSigners totalAffected daysBeforeExpiry : Nat) : Bool :=
  (totalAffected > 0) && (2 * affectedSigners > totalAffected) && (daysBeforeExpiry ≥ 60)

/-- Art. 248 CT final para.: Dismissal indemnity during revision if contract stipulates strictly > 12 months salary. -/
def rule_art248_dismissalDuringRevisionIndemnity
    (isStableOrPermanent : Bool) (monthlyWageCents contractIndemnityCents : Cents) : Cents :=
  if contractIndemnityCents > 12 * monthlyWageCents then
    contractIndemnityCents
  else
    rule_art233_dismissalDuringNegotiationIndemnity isStableOrPermanent monthlyWageCents contractIndemnityCents

/-- Art. 250 CT: Collective contract terminates only on Art. 169 nums. 1, 2, 3, 4, 6 (excludes 5, 7, 8, 9) or unreplaced dissolution. -/
def rule_art250_terminatesByArt169Numeral (numeral : Nat) (assocDissolvedWithoutSuccessor : Bool) : Bool :=
  assocDissolvedWithoutSuccessor ||
  (numeral == 1 || numeral == 2 || numeral == 3 || numeral == 4 || numeral == 6)

/-- Art. 252 CT: Bilateral 2/3 supermajority of both employers and organized workers in the industry/province. -/
def rule_art252_mandatoryTwoThirdsMet
    (signEmployers totalEmployers signWorkers totalWorkers : Nat) : Bool :=
  (totalEmployers > 0) && (totalWorkers > 0) &&
  (3 * signEmployers ≥ 2 * totalEmployers) &&
  (3 * signWorkers ≥ 2 * totalWorkers)

/-- Art. 254 & Art. 255 CT: Mandatory contract decree requires >15 days elapsed without opposition (or opposition dismissed). -/
def rule_art255_decreeReady (daysSincePublication : Nat) (hasValidOpposition : Bool) : Bool :=
  (daysSincePublication > 15) && (!hasValidOpposition)

/-- Art. 258 CT: Mandatory contract term ≤ 2 years; auto-renews if majority fails to denounce >= 3 months before expiry. -/
def rule_art258_autoRenews (monthsBeforeExpiry : Nat) (majorityDenounced : Bool) : Bool :=
  !(majorityDenounced && (monthsBeforeExpiry ≥ 3))

/-- Complete ordered list of all 42 articles in Título II (Arts. 220–261). -/
def articles : List ArticleRecord :=
  [ art220, art221, art222, art223, art224, art225, art226, art227, art228, art229
  , art230, art231, art232, art233, art234, art235, art236, art237, art238, art239
  , art240, art241, art242, art243, art244, art245, art246, art247, art248, art249
  , art250, art251, art252, art253, art254, art255, art256, art257, art258, art259
  , art260, art261
  ]

/-! ## Verified Theorems (kernel-checked, zero incomplete proofs) -/

theorem count_exact : articles.length = 42 := by decide

theorem unique_ids : hasUniqueIds articles = true := by decide

theorem all_tituloII_active : (activeArticles articles).length = 42 := by decide

theorem reformed_articles_count :
    (articles.filter (fun a => match a.status with | .reformado _ => true | _ => false)).length = 4 := by
  decide

/-- Art. 221 CT: Public/social-purpose representation fails above 15 principal representatives even with 100% support. -/
theorem art221_public_15_rep_cap :
    rule_art221_bargainingAgentValid true false false 100 100 15 = true ∧
    rule_art221_bargainingAgentValid true false false 100 100 16 = false := by
  decide

/-- Art. 224 num. 5 CT: Public-sector 240h/month overtime divisor yields a lower hourly base than a 160h workweek divisor. -/
theorem art224_240h_divisor_reduces_hourly_base (monthlyWageCents : Cents) :
    rule_art224_publicOvertimeHourlyBaseCents monthlyWageCents ≤ monthlyWageCents / 160 := by
  unfold rule_art224_publicOvertimeHourlyBaseCents
  exact Nat.div_le_div_left (by decide : 160 ≤ 240) (by decide : 0 < 160)

/--
Art. 233 vs. Art. 248 CT non-monotonicity cliff:
During initial negotiation (Art. 233), a stable worker with a 13× wage indemnity receives `12 + 13 = 25` months.
During revision (Art. 248 final para.), stipulating `> 12` months suppresses Art. 233, dropping payout from `24` months
(when contract = 12×) to `13` months (when contract = 13×).
-/
theorem art233_vs_art248_revision_cliff (wage : Cents) (hw : 0 < wage) :
    rule_art248_dismissalDuringRevisionIndemnity true wage (12 * wage) = 24 * wage ∧
    rule_art248_dismissalDuringRevisionIndemnity true wage (13 * wage) = 13 * wage ∧
    rule_art248_dismissalDuringRevisionIndemnity true wage (13 * wage) <
      rule_art248_dismissalDuringRevisionIndemnity true wage (12 * wage) := by
  unfold rule_art248_dismissalDuringRevisionIndemnity rule_art233_dismissalDuringNegotiationIndemnity
  have h12 : ¬(12 * wage > 12 * wage) := Nat.lt_irrefl _
  have h13 : 13 * wage > 12 * wage := Nat.mul_lt_mul_of_pos_right (by decide : 12 < 13) hw
  have h24 : 12 * wage + 12 * wage = 24 * wage := by rw [← Nat.add_mul]
  have hlt : 13 * wage < 24 * wage := Nat.mul_lt_mul_of_pos_right (by decide : 13 < 24) hw
  simp [h12, h13, h24, hlt]

/-- Art. 247 CT (2017 unnumbered clause) overrides Art. 220's universal scope for post-21-XII-2015 public workers. -/
theorem art247_excludes_post_2015_public_worker_despite_art220 :
    rule_art220_coveredByCollectiveContract true false = true ∧
    rule_art247_publicCollectiveProtected false true false true = false := by
  decide

/-- Art. 244 & Art. 257 CT: Collective/mandatory floor never reduces worker entitlements. -/
theorem art244_and_art257_never_reduces_floor (floor individual : Cents) :
    floor ≤ rule_art244_effectiveEntitlement floor individual ∧
    individual ≤ rule_art244_effectiveEntitlement floor individual := by
  exact ⟨Nat.le_max_left floor individual, Nat.le_max_right floor individual⟩

/-- Art. 252 & Art. 258 CT: Bilateral 2/3 supermajority boundary and 3-month tacit-renewal cliff. -/
theorem art252_and_art258_boundaries :
    rule_art252_mandatoryTwoThirdsMet 2 3 66 99 = true ∧
    rule_art252_mandatoryTwoThirdsMet 2 3 65 99 = false ∧
    rule_art258_autoRenews 3 true = false ∧
    rule_art258_autoRenews 2 true = true := by
  decide

end EcuadorLaborLaw.Corpus.TituloII_Colectivo
