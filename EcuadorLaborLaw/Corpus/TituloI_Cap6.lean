import EcuadorLaborLaw.Corpus.Schema

/-!
# Código del Trabajo — Título I, Cap. VI: Salarios, Sueldos, Utilidades y Bonificaciones (Arts. 79–116)

Line-by-line formalization of all **41 articles** (Arts. 79 through 116, including innumerated
articles `97.1`, `103.1`, and `105.1`) of Ecuador's *Código del Trabajo* (Codificación No. 2005-017,
updated through Suplemento del Registro Oficial No. 286, 18-V-2026).
Pure law: zero exogenous economic models.
-/

namespace EcuadorLaborLaw.Corpus.TituloI_Cap6

/-- Art. 79.- Igualdad de remuneración. -/
def art79 : ArticleRecord := {
  id := "79"
  artNum := 79
  titulo := "Título I"
  heading := "Igualdad de remuneración"
  status := .reformado "Sustituido por Art. 23 de la Ley s/n (R.O. 234-S, 20-I-2023)"
  category := .remuneracionUtilidades
  summary := "A trabajo de igual valor corresponde igual remuneración, evaluado objetivamente por funciones, formación, desempeño y condiciones laborales, sin discriminación alguna."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 80.- Salario y sueldo. -/
def art80 : ArticleRecord := {
  id := "80"
  artNum := 80
  titulo := "Título I"
  heading := "Salario y sueldo"
  status := .vigente
  category := .definicion
  summary := "Salario es el estipendio pagado al obrero por jornadas (jornal), unidades de obra o tareas; sueldo es la remuneración mensual del empleado sin suprimir días no laborables."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 81.- Estipulación de sueldos y salarios. -/
def art81 : ArticleRecord := {
  id := "81"
  artNum := 81
  titulo := "Título I"
  heading := "Estipulación de sueldos y salarios"
  status := .reformado "Sustituido por Ley s/n (R.O. 351-S, 29-XII-2010), D.E. 500 (R.O. 395-S, 12-XII-2015) y Ley s/n Art. 13 (R.O. 483-3S, 20-IV-2015)"
  category := .remuneracionUtilidades
  summary := "Estipulación libre sin bajar de mínimos legales (Art. 117); define Salario Básico (excluye horas extras, comisiones, utilidades, décimos y fondos); fijado por CNTS o MDT hacia salario digno."
  monetaryUnit := .none
  threshold := none
  citesCT := ["117"]
}

/-- Art. 82.- Remuneraciones por horas: diarias, semanales y mensuales. -/
def art82 : ArticleRecord := {
  id := "82"
  artNum := 82
  titulo := "Título I"
  heading := "Remuneraciones por horas: diarias, semanales y mensuales"
  status := .reformado "Contratación por horas derogada por Disp. Final del Mandato Constituyente 8 (R.O. 330-S, 6-V-2008); vigente resto sobre jornada parcial permanente"
  category := .remuneracionUtilidades
  summary := "Pago por días, semanas o meses (contratación por horas derogada por Mandato 8). Jornada parcial permanente se paga proporcionalmente al mínimo legal y beneficios indivisibles íntegros."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 83.- Plazo para pagos. -/
def art83 : ArticleRecord := {
  id := "83"
  artNum := 83
  titulo := "Título I"
  heading := "Plazo para pagos"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "El plazo para el pago de salarios no podrá ser mayor de una semana, y el pago de sueldos no mayor de un mes."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 7
    isHeadcountNotFTE := false
    description := "Plazo máximo de pago: 1 semana (7 días) para salarios y 1 mes para sueldos"
  }
  citesCT := []
}

/-- Art. 84.- Remuneración semanal, por tarea y por obra. -/
def art84 : ArticleRecord := {
  id := "84"
  artNum := 84
  titulo := "Título I"
  heading := "Remuneración semanal, por tarea y por obra"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "Si el trabajo fuere por tarea o por obra entregable por partes, el trabajador tiene derecho a que cada semana se le reciba lo ejecutado y se le abone su valor."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 7
    isHeadcountNotFTE := false
    description := "Recepción y abono semanal (cada 7 días) en trabajo por tarea u obra por partes"
  }
  citesCT := []
}

/-- Art. 85.- Anticipo de remuneración por obra completa. -/
def art85 : ArticleRecord := {
  id := "85"
  artNum := 85
  titulo := "Título I"
  heading := "Anticipo de remuneración por obra completa"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "En obra que solo puede entregarse completa, se anticipará al menos la tercera parte del precio total más lo necesario para útiles y materiales, pudiendo exigir el empleador garantía."
  monetaryUnit := .none
  threshold := some {
    metric := "pct_bps"
    cutoff := 3333
    isHeadcountNotFTE := false
    description := "Anticipo mínimo de la tercera parte (1/3) del precio total de la obra completa"
  }
  citesCT := []
}

/-- Art. 86.- A quién y dónde debe pagarse. -/
def art86 : ArticleRecord := {
  id := "86"
  artNum := 86
  titulo := "Título I"
  heading := "A quién y dónde debe pagarse"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "Los sueldos y salarios deben pagarse directamente al trabajador o a la persona por él designada, en el lugar donde preste sus servicios, salvo convenio escrito en contrario."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 87.- Pago en moneda de curso legal. -/
def art87 : ArticleRecord := {
  id := "87"
  artNum := 87
  titulo := "Título I"
  heading := "Pago en moneda de curso legal"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "Pago en efectivo exclusivamente en moneda de curso legal; prohíbe pagarés, vales o cupones y períodos mayores a un mes; cheque o giro solo en casos autorizados; prohíbe descuentos."
  monetaryUnit := .none
  threshold := some {
    metric := "months"
    cutoff := 1
    isHeadcountNotFTE := false
    description := "Prohíbe instrumentos representativos de moneda y períodos de pago mayores a 1 mes"
  }
  citesCT := []
}

/-- Art. 88.- Crédito privilegiado de primera clase. -/
def art88 : ArticleRecord := {
  id := "88"
  artNum := 88
  titulo := "Título I"
  heading := "Crédito privilegiado de primera clase"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "Lo adeudado al trabajador por salarios, sueldos, indemnizaciones y pensiones jubilares constituye crédito privilegiado de primera clase, con preferencia aun sobre créditos hipotecarios."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 89.- Acción por colusión en reclamos laborales. -/
def art89 : ArticleRecord := {
  id := "89"
  artNum := 89
  titulo := "Título I"
  heading := "Acción por colusión en reclamos laborales"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "Acreedores hipotecarios o prendarios pueden retener dineros de remate por acción de colusión; caduca en 30 días sin demanda o impulso; rechazo conlleva multa del 20% al trabajador."
  monetaryUnit := .percentPool 2000
  threshold := some {
    metric := "days"
    cutoff := 30
    isHeadcountNotFTE := false
    description := "Plazo de 30 días para presentar o impulsar demanda de colusión antes de liberar fondos"
  }
  citesCT := []
}

/-- Art. 90.- Retención limitada de la remuneración por el empleador. -/
def art90 : ArticleRecord := {
  id := "90"
  artNum := 90
  titulo := "Título I"
  heading := "Retención limitada de la remuneración por el empleador"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "El empleador puede retener hasta el 10% de la remuneración mensual por anticipos o compra de artículos de la empresa; prohíbe retener por deudas de terceros salvo Art. 42 num. 6."
  monetaryUnit := .wageMultiple 1000
  threshold := some {
    metric := "pct_bps"
    cutoff := 1000
    isHeadcountNotFTE := false
    description := "Tope máximo de retención mensual del 10% (1000 bps) de la remuneración"
  }
  citesCT := ["42"]
}

/-- Art. 91.- Inembargabilidad de la remuneración. -/
def art91 : ArticleRecord := {
  id := "91"
  artNum := 91
  titulo := "Título I"
  heading := "Inembargabilidad de la remuneración"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "La remuneración del trabajo será inembargable, salvo para el pago de pensiones alimenticias."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 92.- Garantía para parturientas. -/
def art92 : ArticleRecord := {
  id := "92"
  artNum := 92
  titulo := "Título I"
  heading := "Garantía para parturientas"
  status := .vigente
  category := .derechoBeneficio
  summary := "No cabe retención ni embargo de la remuneración que perciban las mujeres durante las 2 semanas anteriores al parto y las 6 semanas posteriores al mismo."
  monetaryUnit := .none
  threshold := some {
    metric := "weeks"
    cutoff := 8
    isHeadcountNotFTE := false
    description := "Inembargabilidad absoluta durante 2 semanas preparto y 6 semanas posparto"
  }
  citesCT := []
}

/-- Art. 93.- Derecho a remuneración íntegra. -/
def art93 : ArticleRecord := {
  id := "93"
  artNum := 93
  titulo := "Título I"
  heading := "Derecho a remuneración íntegra"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "En los días de descanso obligatorio del Art. 65 el trabajador recibe remuneración íntegra; en pago por unidades de obra se promedian los 5 días anteriores al descanso."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 5
    isHeadcountNotFTE := false
    description := "Promedio de los 5 días anteriores para remuneración por obra en días de descanso"
  }
  citesCT := ["65"]
}

/-- Art. 94.- Condena al empleador moroso. -/
def art94 : ArticleRecord := {
  id := "94"
  artNum := 94
  titulo := "Título I"
  heading := "Condena al empleador moroso"
  status := .vigente
  category := .sancionMulta
  summary := "Empleador moroso demandado judicialmente paga el triple del último trimestre adeudado; en vía administrativa tiene 5 días para pagar o convenir o sufre recargo del 100% exigible en 3 días."
  monetaryUnit := .wageMultiple 30000
  threshold := some {
    metric := "days"
    cutoff := 5
    isHeadcountNotFTE := false
    description := "5 días para desvirtuar/pagar mínimos (recargo 100% en 3 días); triple recargo judicial sobre último trimestre"
  }
  citesCT := []
}

/-- Art. 95.- Sueldo o salario y retribución accesoria. -/
def art95 : ArticleRecord := {
  id := "95"
  artNum := 95
  titulo := "Título I"
  heading := "Sueldo o salario y retribución accesoria"
  status := .reformado "Reformado por Ley s/n Art. 4 num. 1 (R.O. 644-S, 29-VII-2009) y Disp. Ref. Quinta num. 5 (R.O. 351-S, 29-XII-2010)"
  category := .definicion
  summary := "Define base remunerativa para indemnizaciones (dinero, especie, horas extras, destajo, comisiones, IESS asumido); excluye utilidades, fondo de reserva mensual, viáticos, décimos y salario digno."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 96.- Pago en días hábiles. -/
def art96 : ArticleRecord := {
  id := "96"
  artNum := 96
  titulo := "Título I"
  heading := "Pago en días hábiles"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "El salario o sueldo debe abonarse en días hábiles, durante las horas y en el sitio de trabajo; prohíbe el pago en expendios de bebidas alcohólicas o tiendas salvo trabajadores de dichos locales."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 97.- Participación de trabajadores en utilidades de la empresa. -/
def art97 : ArticleRecord := {
  id := "97"
  artNum := 97
  titulo := "Título I"
  heading := "Participación de trabajadores en utilidades de la empresa"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "15% de utilidades líquidas para trabajadores: 10% en partes iguales sin mirar remuneración y 5% según cargas familiares (cónyuge/conviviente, hijos <18 o con discapacidad), proporcional al tiempo."
  monetaryUnit := .percentPool 1500
  threshold := some {
    metric := "age"
    cutoff := 18
    isHeadcountNotFTE := false
    description := "15% utilidades (10% + 5% cargas); hijos menores de 18 años o minusválidos de cualquier edad"
  }
  citesCT := []
}

/-- Art. 97.1.- Límite en la distribución de las utilidades (declarado inconstitucional). -/
def art97_1 : ArticleRecord := {
  id := "97.1"
  artNum := 97
  titulo := "Título I"
  heading := "Límite en la distribución de las utilidades"
  status := .inconstitucionalTotal "Sentencia No. 002-18-SIN-CC num. 2 (R.O. E.C. 40, 6-IV-2018): declaró inconstitucional el Art. 15 Ley Orgánica de Justicia Laboral desde período fiscal 2017"
  category := .remuneracionUtilidades
  summary := "Fijaba tope individual de 24 SBU al reparto de utilidades y destinaba el excedente al IESS solidario; declarado inconstitucional en su totalidad por Sentencia CC 002-18-SIN-CC (2018)."
  monetaryUnit := .sbuMultiple 240000
  threshold := some {
    metric := "sbu_multiple"
    cutoff := 24
    isHeadcountNotFTE := false
    description := "Tope de 24 SBU por trabajador en reparto de utilidades (declarado inconstitucional)"
  }
  citesCT := ["97"]
}

/-- Art. 98.- No tendrán derecho a utilidades. -/
def art98 : ArticleRecord := {
  id := "98"
  artNum := 98
  titulo := "Título I"
  heading := "No tendrán derecho a utilidades"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "Trabajadores que perciban sobresueldos o gratificaciones iguales o superiores al porcentaje de utilidades no participan en el reparto individual; si fueren menores, reciben solo la diferencia."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 99.- Deducción previa del quince por ciento. -/
def art99 : ArticleRecord := {
  id := "99"
  artNum := 99
  titulo := "Título I"
  heading := "Deducción previa del quince por ciento"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "Reservas legales, estatutarias o facultativas y participaciones especiales a directores, gerentes o administradores se calculan luego de deducido el 15% de participación de trabajadores en utilidades."
  monetaryUnit := .percentPool 1500
  threshold := none
  citesCT := []
}

/-- Art. 100.- Utilidades para las personas trabajadoras de empresas de actividades complementarias. -/
def art100 : ArticleRecord := {
  id := "100"
  artNum := 100
  titulo := "Título I"
  heading := "Utilidades para las personas trabajadoras de empresas de actividades complementarias"
  status := .reformado "Reformado por Disp. Final Primera Mandato Constituyente 8 (R.O. 330-S, 6-V-2008) y sustituido por Art. 16 Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .remuneracionUtilidades
  summary := "Trabajadores de actividades complementarias participan en utilidades de la usuaria según tiempo de servicio; excluye prestadoras de servicios técnicos especializados independientes sin vinculación."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 101.- Exoneración del pago de utilidades. -/
def art101 : ArticleRecord := {
  id := "101"
  artNum := 101
  titulo := "Título I"
  heading := "Exoneración del pago de utilidades"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "Quedan exonerados del pago de la participación en las utilidades los artesanos respecto de sus operarios y aprendices."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 102.- Las utilidades no se considerarán remuneración. -/
def art102 : ArticleRecord := {
  id := "102"
  artNum := 102
  titulo := "Título I"
  heading := "Las utilidades no se considerarán remuneración"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "La participación en utilidades líquidas percibida por trabajadores no constituye remuneración para aportes al IESS ni para determinar fondo de reserva o jubilación."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 103.- Unificación de utilidades. -/
def art103 : ArticleRecord := {
  id := "103"
  artNum := 103
  titulo := "Título I"
  heading := "Unificación de utilidades"
  status := .reformado "Sustituido por Art. 17 Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .remuneracionUtilidades
  summary := "Empresas vinculadas que compartan procesos productivos o comerciales en una misma cadena de valor serán consideradas como una sola para el reparto de utilidades por la autoridad laboral."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 103.1.- Empresas Vinculadas. -/
def art103_1 : ArticleRecord := {
  id := "103.1"
  artNum := 103
  titulo := "Título I"
  heading := "Empresas Vinculadas"
  status := .reformado "Agregado por Art. 18 Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .obligacionEmpleador
  summary := "Son empresas vinculadas las domiciliadas en Ecuador cuando una participe directamente en al menos 25% del capital de otra, respondiendo subsidiariamente en proporción a su capital (admite prueba)."
  monetaryUnit := .none
  threshold := some {
    metric := "capital_pct_bps"
    cutoff := 2500
    isHeadcountNotFTE := false
    description := "Participación directa mínima del 25% (2500 bps) en capital para vinculación y responsabilidad subsidiaria"
  }
  citesCT := []
}

/-- Art. 104.- Determinación de utilidades en relación al impuesto a la renta. -/
def art104 : ArticleRecord := {
  id := "104"
  artNum := 104
  titulo := "Título I"
  heading := "Determinación de utilidades en relación al impuesto a la renta"
  status := .reformado "Reformado por Ley s/n Art. 3 (R.O. 797-2S, 26-IX-2012) y sustituido por Art. 19 Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .procedimientoAutoridad
  summary := "Utilidades se calculan según declaraciones o determinaciones firmes del Impuesto a la Renta (SRI); tras orden firme del MDT el empleador paga en 30 días más intereses, sujeto a coactiva inimpugnable."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 30
    isHeadcountNotFTE := false
    description := "Término de 30 días para pagar utilidades e intereses tras notificación firme del MDT"
  }
  citesCT := []
}

/-- Art. 105.- Plazo para pago de utilidades. -/
def art105 : ArticleRecord := {
  id := "105"
  artNum := 105
  titulo := "Título I"
  heading := "Plazo para pago de utilidades"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "Liquidación hasta el 31 de marzo y pago individual dentro de los 15 días siguientes; la falta de remisión de comprobantes a la Dirección Regional acarrea multa conforme al Art. 628."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 15
    isHeadcountNotFTE := false
    description := "Plazo de 15 días desde la liquidación (hasta 31 de marzo) para pagar utilidades"
  }
  citesCT := ["628"]
}

/-- Art. 105.1.- Pago de utilidades en acciones (innumerado). -/
def art105_1 : ArticleRecord := {
  id := "105.1"
  artNum := 105
  titulo := "Título I"
  heading := "Pago de utilidades en acciones"
  status := .reformado "Agregado por Disp. Ref. Quinta num. 2 Ley s/n (R.O. 351-S, 29-XII-2010)"
  category := .remuneracionUtilidades
  summary := "Previo acuerdo entre trabajador y patrono, todo o parte de las utilidades pueden cancelarse en acciones de la empresa, siempre que cotice en Bolsa de Valores y cumpla protocolo de ética y reglamento."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 106.- Utilidades no cobradas. -/
def art106 : ArticleRecord := {
  id := "106"
  artNum := 106
  titulo := "Título I"
  heading := "Utilidades no cobradas"
  status := .reformado "Sustituido por Art. 20 Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .remuneracionUtilidades
  summary := "Utilidades no cobradas se depositan en cuenta bancaria dentro de 30 días y se publican en prensa; tras 1 año sin cobro se depositan al IESS en 15 días (Régimen Solidario); retardo se sanciona con el duplo."
  monetaryUnit := .none
  threshold := some {
    metric := "days"
    cutoff := 30
    isHeadcountNotFTE := false
    description := "30 días para depósito bancario; 1 año de custodia; 15 días adicionales para transferir al IESS"
  }
  citesCT := []
}

/-- Art. 107.- Sanción por declaración falsa de utilidades. -/
def art107 : ArticleRecord := {
  id := "107"
  artNum := 107
  titulo := "Título I"
  heading := "Sanción por declaración falsa de utilidades"
  status := .vigente
  category := .sancionMulta
  summary := "Multa de 10 a 20 salarios mínimos vitales (SMVG = $4, es decir $40 a $80) por falsedad dolosa o elusión de utilidades tras fiscalización del SRI; su producto se acumula al 15% del Art. 97."
  monetaryUnit := .smvgLegacy 1000
  threshold := some {
    metric := "smvg"
    cutoff := 10
    isHeadcountNotFTE := false
    description := "Multa de 10 a 20 SMVG ($40 a $80) por falsedad dolosa en utilidades"
  }
  citesCT := ["97"]
}

/-- Art. 108.- Anticipo de utilidades e impuesto a la renta. -/
def art108 : ArticleRecord := {
  id := "108"
  artNum := 108
  titulo := "Título I"
  heading := "Anticipo de utilidades e impuesto a la renta"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "Las empresas pueden conceder anticipos imputables al 15% de utilidades líquidas; la participación en utilidades no se considera renta particular ni está sujeta a gravamen tributario alguno."
  monetaryUnit := .percentPool 1500
  threshold := none
  citesCT := []
}

/-- Art. 109.- Garantías en la participación de utilidades. -/
def art109 : ArticleRecord := {
  id := "109"
  artNum := 109
  titulo := "Título I"
  heading := "Garantías en la participación de utilidades"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "La participación en las utilidades de las empresas que perciban los trabajadores tendrá las mismas garantías que tiene la remuneración."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 110.- Facultad del Ministro relativa al pago de utilidades. -/
def art110 : ArticleRecord := {
  id := "110"
  artNum := 110
  titulo := "Título I"
  heading := "Facultad del Ministro relativa al pago de utilidades"
  status := .vigente
  category := .procedimientoAutoridad
  summary := "El Ministro de Trabajo y Empleo resolverá las dudas que se presentaren en la aplicación de las disposiciones relativas al pago de utilidades."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 111.- Derecho a la décima tercera remuneración o bono navideño. -/
def art111 : ArticleRecord := {
  id := "111"
  artNum := 111
  titulo := "Título I"
  heading := "Derecho a la décima tercera remuneración o bono navideño"
  status := .reformado "Sustituido por Art. 21 Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .remuneracionUtilidades
  summary := "Pago mensual equivalente a la doceava parte (1/12) de las remuneraciones percibidas en el año calendario (calculadas según Art. 95), o acumulada hasta el 24 de diciembre a pedido escrito."
  monetaryUnit := .wageMultiple 833
  threshold := some {
    metric := "months"
    cutoff := 12
    isHeadcountNotFTE := false
    description := "Doceava parte (1/12) mensual o acumulada hasta el 24 de diciembre a solicitud escrita"
  }
  citesCT := ["95"]
}

/-- Art. 112.- Exclusión de la decimotercera remuneración. -/
def art112 : ArticleRecord := {
  id := "112"
  artNum := 112
  titulo := "Título I"
  heading := "Exclusión de la decimotercera remuneración"
  status := .reformado "Sustituido por Art. 50 Ley s/n (R.O. 309-S, 21-VIII-2018)"
  category := .remuneracionUtilidades
  summary := "La decimotercera remuneración no integra la remuneración anual para aportes al IESS, fondo de reserva, jubilación, indemnizaciones, vacaciones ni cálculo del impuesto a la renta del trabajo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 113.- Derecho a la decimacuarta remuneración. -/
def art113 : ArticleRecord := {
  id := "113"
  artNum := 113
  titulo := "Título I"
  heading := "Derecho a la decimacuarta remuneración"
  status := .reformado "Reformado por Ley 2007-77 Art. 1 (R.O. 75, 2-V-2007) y sustituido por Art. 22 Ley s/n (R.O. 483-3S, 20-IV-2015)"
  category := .remuneracionUtilidades
  summary := "Bonificación mensual de 1/12 de la remuneración básica mínima unificada (1 SBU anual), o acumulada hasta 15-mar (Costa/Insular) o 15-ago (Sierra/Amazónica); incluye jubilados y pago proporcional."
  monetaryUnit := .sbuMultiple 10000
  threshold := some {
    metric := "months"
    cutoff := 12
    isHeadcountNotFTE := false
    description := "1/12 del SBU mensual o 1 SBU anual acumulado (15-mar Costa/Insular, 15-ago Sierra/Amazónica)"
  }
  citesCT := []
}

/-- Art. 114.- Garantía de la decimacuarta remuneración. -/
def art114 : ArticleRecord := {
  id := "114"
  artNum := 114
  titulo := "Título I"
  heading := "Garantía de la decimacuarta remuneración"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "La decimacuarta remuneración gozará de las mismas garantías señaladas en el artículo 112 de este Código."
  monetaryUnit := .none
  threshold := none
  citesCT := ["112"]
}

/-- Art. 115.- Exclusión de operarios y aprendices. -/
def art115 : ArticleRecord := {
  id := "115"
  artNum := 115
  titulo := "Título I"
  heading := "Exclusión de operarios y aprendices"
  status := .vigente
  category := .modalidadEspecial
  summary := "Quedan excluidos de las gratificaciones a las que se refiere el Parágrafo 3ro (décima tercera y décima cuarta remuneraciones) los operarios y aprendices de artesanos."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 116.- Precedentes legales. -/
def art116 : ArticleRecord := {
  id := "116"
  artNum := 116
  titulo := "Título I"
  heading := "Precedentes legales"
  status := .vigente
  category := .remuneracionUtilidades
  summary := "Los precedentes legales relativos a las remuneraciones del Parágrafo 3ro se tomarán en cuenta con relación a épocas anteriores a la vigencia de esta codificación, en cuanto fueren necesarios."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-! ## Executable Legal Rules (Arts. 79–116 CT) -/

/-- Art. 79 CT: Work of equal value requires equal remuneration without discrimination. -/
def rule_art79_equalWorkCompliant (equalValue : Bool) (remunA remunB : Cents) : Bool :=
  if equalValue then remunA == remunB else true

/-- Art. 81 CT: Contracted base salary must be at least the statutory/sectoral minimum floor. -/
def rule_art81_meetsStatutoryFloor (contractedBaseCents statutoryMinCents : Cents) : Bool :=
  statutoryMinCents ≤ contractedBaseCents

/-- Art. 82 CT: Permanent part-time proportional floor relative to full-time minimum. -/
def rule_art82_partTimeProportionalMin
    (fullTimeMinCents hoursWorked fullTimeHours : Nat) : Cents :=
  if fullTimeHours = 0 then 0 else (fullTimeMinCents * hoursWorked) / fullTimeHours

/-- Art. 82 CT: Indivisible statutory benefits must be paid in full even on part-time contracts. -/
def rule_art82_indivisibleBenefit (fullBenefitCents : Cents) : Cents :=
  fullBenefitCents

/-- Art. 83 CT: Maximum payment interval is 7 days for salario (obrero) and 30 days for sueldo. -/
def rule_art83_maxPaymentDays (isSalario : Bool) : Nat :=
  if isSalario then 7 else 30

def rule_art83_paymentTimely (isSalario : Bool) (elapsedDays : Nat) : Bool :=
  elapsedDays ≤ rule_art83_maxPaymentDays isSalario

/-- Art. 85 CT: Complete-delivery work requires advance ≥ 1/3 of total price + tools/materials. -/
def rule_art85_advanceSufficient
    (totalPriceCents toolsAndMaterialsCents advanceCents : Cents) : Bool :=
  totalPriceCents + 3 * toolsAndMaterialsCents ≤ 3 * advanceCents

/-- Art. 87 CT: Cash remuneration requires legal tender, period ≤ 1 month, no vouchers/unlawful cuts. -/
def rule_art87_paymentValid
    (isLegalTenderOrAuthorizedCheque : Bool) (periodMonths : Nat) (hasUnlawfulDeduction : Bool) : Bool :=
  isLegalTenderOrAuthorizedCheque && (periodMonths ≤ 1) && !hasUnlawfulDeduction

/-- Art. 89 CT: Creditor collusion challenge expires after 30 days; dismissal penalty is 20% of retained funds. -/
def rule_art89_collusionReleaseTriggered (daysSinceRetention daysWithoutImpulse : Nat) : Bool :=
  30 ≤ daysSinceRetention || 30 ≤ daysWithoutImpulse

def rule_art89_collusionDismissalFine (retainedCents : Cents) : Cents :=
  applyBps retainedCents 2000

/-- Art. 90 CT: Employer retention capped at 10% (1000 bps) of monthly remuneration; third-party debts barred unless Art. 42.6. -/
def rule_art90_maxMonthlyRetention (monthlyRemunCents : Cents) : Cents :=
  applyBps monthlyRemunCents 1000

def rule_art90_retentionPermitted
    (monthlyRemunCents retainedCents : Cents)
    (isThirdPartyDebt hasLegalLiabilityOrArt42_6 : Bool) : Bool :=
  retainedCents ≤ rule_art90_maxMonthlyRetention monthlyRemunCents &&
  (!isThirdPartyDebt || hasLegalLiabilityOrArt42_6)

/-- Art. 91 CT: Remuneration is exempt from garnishment except for child support / alimony. -/
def rule_art91_garnishmentPermitted (isPensionAlimenticia : Bool) : Bool :=
  isPensionAlimenticia

/-- Art. 92 CT: Absolute protection against retention/garnishment 2 weeks before & 6 weeks after birth. -/
def rule_art92_maternityProtected (weeksBeforeBirth weeksAfterBirth : Nat) : Bool :=
  weeksBeforeBirth ≤ 2 || weeksAfterBirth ≤ 6

/-- Art. 93 CT: Piecework holiday pay averages the 5 preceding days. -/
def rule_art93_pieceworkHolidayPay (sumPrior5DaysCents : Cents) : Cents :=
  sumPrior5DaysCents / 5

/-- Art. 94 CT: Judicial condemnation = 3× unpaid last quarter; administrative non-cure after 5 days = 100% surcharge. -/
def rule_art94_judicialTriplePenalty (unpaidLastQuarterCents : Cents) : Cents :=
  3 * unpaidLastQuarterCents

def rule_art94_adminSurcharge (minimumWageDiffCents : Cents) : Cents :=
  minimumWageDiffCents

def rule_art94_adminCureWindowDays : Nat := 5
def rule_art94_adminDepositDaysAfterOrder : Nat := 3

/-- Art. 95 CT: Indemnity remuneration base includes regular/variable items and excludes statutory non-computables. -/
def rule_art95_indemnityBase
    (baseMoneyServicesKind overtimeAndSupplements pieceworkAndCommissions
     profitParticipationBonus assumedIessEmployeeContrib : Cents) : Cents :=
  baseMoneyServicesKind + overtimeAndSupplements + pieceworkAndCommissions +
  profitParticipationBonus + assumedIessEmployeeContrib

/-- Art. 97 CT: 15% profit pool split 10% equally (by days worked) + 5% by family dependents. -/
def rule_art97_totalProfitPool (netProfitsCents : Cents) : Cents :=
  applyBps netProfitsCents 1500

def rule_art97_tenPctPool (netProfitsCents : Cents) : Cents :=
  applyBps netProfitsCents 1000

def rule_art97_fivePctPool (netProfitsCents : Cents) : Cents :=
  applyBps netProfitsCents 500

def rule_art97_eligibleDependent
    (isSpouseOrPartner isChild hasDisability : Bool) (childAge : Nat) : Bool :=
  isSpouseOrPartner || (isChild && (childAge < 18 || hasDisability))

/-- Art. 97.1 CT (STRUCK DOWN by CC 002-18-SIN-CC): Hypothetical 24-SBU individual cap that is now inoperative. -/
def rule_art97_1_struckDown24SbuCap (uncappedShareCents sbuCents : Cents) : Cents :=
  min uncappedShareCents (24 * sbuCents)

/-- Art. 98 CT: Contractual bonuses offset profit sharing; worker receives only positive excess if any. -/
def rule_art98_profitSharePayable (profitShareCents bonusesReceivedCents : Cents) : Cents :=
  profitShareCents - bonusesReceivedCents

/-- Art. 99 CT: Corporate reserves and director bonuses are computed after deducting the 15% worker pool. -/
def rule_art99_postWorkerPoolBase (netProfitsCents : Cents) : Cents :=
  netProfitsCents - rule_art97_totalProfitPool netProfitsCents

/-- Art. 101 CT: Artisans are exempt from profit sharing with respect to operarios and aprendices. -/
def rule_art101_artisanExempt (isArtisanWorkerOperarioOrAprendiz : Bool) : Bool :=
  isArtisanWorkerOperarioOrAprendiz

/-- Art. 103.1 CT: Linked enterprise presumption triggers at ≥ 25% (2500 bps) direct equity participation. -/
def rule_art103_1_isLinkedEnterprise (directEquityBps : Bps) : Bool :=
  2500 ≤ directEquityBps

def rule_art103_1_subsidiaryShare (obligationCents directEquityBps : Nat) : Cents :=
  applyBps obligationCents directEquityBps

/-- Art. 104 CT: Payment deadline after final SRI/MDT tax audit notification = 30 days. -/
def rule_art104_auditPaymentDeadlineDays : Nat := 30

/-- Art. 105 CT: Profit liquidation by March 31; payment within 15 days thereafter. -/
def rule_art105_paymentGraceDaysAfterLiquidation : Nat := 15

/-- Art. 106 CT: Unclaimed profits deadlines (30d bank, 365d wait, 15d IESS) and 2× delay penalty. -/
def rule_art106_bankDepositDays : Nat := 30
def rule_art106_iessTransferDelayPenalty (undepositedCents : Cents) : Cents :=
  2 * undepositedCents

/-- Art. 107 CT: Obsolete SMVG-indexed fine (10–20 SMVG at $4.00/SMVG = $40–$80) for profit fraud. -/
def rule_art107_smvgCents : Cents := 400
def rule_art107_falseProfitFineCents (smvgMultiplier : Nat) : Cents :=
  let clamped := max 10 (min 20 smvgMultiplier)
  clamped * rule_art107_smvgCents

/-- Art. 111 CT: 13th salary = 1/12 of annual Art. 95 computable remuneration. -/
def rule_art111_decimoTerceroAnnual (annualComputableRemunCents : Cents) : Cents :=
  annualComputableRemunCents / 12

def rule_art111_decimoTerceroMonthly (monthlyComputableRemunCents : Cents) : Cents :=
  monthlyComputableRemunCents / 12

/-- Art. 113 CT: 14th salary = 1 SBU annually (1/12 SBU monthly), proportional by months worked. -/
def rule_art113_decimoCuartoMonthly (sbuCents : Cents) : Cents :=
  sbuCents / 12

def rule_art113_decimoCuartoProportional (sbuCents monthsWorked : Nat) : Cents :=
  (sbuCents * min 12 monthsWorked) / 12

/-- Art. 115 CT: Artisan operarios and aprendices are excluded from 13th and 14th salaries. -/
def rule_art115_eligibleForAdditionalBonuses (isArtisanOperarioOrAprendiz : Bool) : Bool :=
  !isArtisanOperarioOrAprendiz

/-- Complete ordered list of all 41 articles in Título I, Cap. VI (Arts. 79–116). -/
def articles : List ArticleRecord :=
  [ art79, art80, art81, art82, art83, art84, art85, art86, art87, art88
  , art89, art90, art91, art92, art93, art94, art95, art96, art97, art97_1
  , art98, art99, art100, art101, art102, art103, art103_1, art104, art105, art105_1
  , art106, art107, art108, art109, art110, art111, art112, art113, art114, art115
  , art116
  ]

/-! ## Verified Theorems (0 sorry) -/

theorem count_exact : articles.length = 41 := by decide

theorem unique_ids : hasUniqueIds articles = true := by decide

theorem active_and_unconstitutional_counts :
    (activeArticles articles).length = 40 ∧
    (articles.filter (fun a => !a.status.isActive)).length = 1 := by decide

theorem sbu_and_legacy_audit :
    sbuIndexedArticles articles = [art113] ∧
    legacyNominalArticles articles = [art107] := by decide

/--
Art. 97.1 vs Art. 97 CT: The 24-SBU individual profit-sharing cap was struck down as
totally unconstitutional (`CC 002-18-SIN-CC`), so high-profit workers retain their full
Art. 97 share rather than forfeiting the excess above 24 SBU.
-/
theorem art97_1_cap_inoperative_example :
    art97_1.status.isActive = false ∧
    rule_art97_1_struckDown24SbuCap (dollars 20000) (dollars 482) = dollars 11568 ∧
    dollars 11568 < dollars 20000 := by decide

/--
Art. 107 CT Obsolete Fine Theorem: Despite targeting intentional corporate profit-sharing fraud
(`falsedad imputable a dolo`), the statutory fine of 10–20 SMVG ($4.00/SMVG) is capped at
$80.00 (8,000 cents)—less than 17% of a single 2026 SBU ($482.00 = 48,200 cents).
-/
theorem art107_frozen_smvg_fine_bounded_at_80_usd (m : Nat) :
    4000 ≤ rule_art107_falseProfitFineCents m ∧
    rule_art107_falseProfitFineCents m ≤ 8000 := by
  unfold rule_art107_falseProfitFineCents rule_art107_smvgCents
  constructor
  · exact Nat.le_trans (by decide : 4000 ≤ 10 * 400)
      (Nat.mul_le_mul_right 400 (Nat.le_max_left 10 _))
  · have h : max 10 (min 20 m) ≤ 20 := Nat.max_le.mpr ⟨by decide, Nat.min_le_left 20 m⟩
    exact Nat.le_trans (Nat.mul_le_mul_right 400 h) (by decide : 20 * 400 ≤ 8000)

/--
Art. 103.1 CT Equity Cliff Theorem: A 1-bps increase in direct capital participation from
24.99% (2499 bps) to 25.00% (2500 bps) flips subsidiary enterprise liability from `false` to `true`.
-/
theorem art103_1_equity_cliff_at_25pct :
    rule_art103_1_isLinkedEnterprise 2499 = false ∧
    rule_art103_1_isLinkedEnterprise 2500 = true := by decide

/--
Art. 94 CT Enforcement Asymmetry Theorem: Judicial recovery imposes a triple (300%) penalty
on unpaid last-quarter wages, strictly exceeding the 100% administrative non-cure surcharge
whenever the unpaid amount is positive.
-/
theorem art94_judicial_strictly_exceeds_admin {amt : Cents} (h : 0 < amt) :
    rule_art94_adminSurcharge amt < rule_art94_judicialTriplePenalty amt := by
  unfold rule_art94_adminSurcharge rule_art94_judicialTriplePenalty
  dsimp [Cents] at h ⊢
  omega

/--
Art. 90 & Art. 98 CT Boundedness Theorems: Monthly employer retention never exceeds the wage,
and offset profit sharing never exceeds the base profit share.
-/
theorem art90_retention_never_exceeds_wage (w : Cents) :
    rule_art90_maxMonthlyRetention w ≤ w := by
  unfold rule_art90_maxMonthlyRetention
  exact Nat.le_trans (applyBps_mono_rate w (by decide : 1000 ≤ 10000)) (Nat.le_of_eq (applyBps_full w))

theorem art98_offset_never_exceeds_share (share bonus : Cents) :
    rule_art98_profitSharePayable share bonus ≤ share := by
  unfold rule_art98_profitSharePayable
  exact Nat.sub_le share bonus

end EcuadorLaborLaw.Corpus.TituloI_Cap6
