import EcuadorLaborLaw.Corpus.Schema

/-!
# Código del Trabajo — Título I, Caps. IV–V: Obligaciones, Prohibiciones, Jornadas y Vacaciones (Arts. 42–78)

Line-by-line formalization of all 44 articles in Chapters IV and V of Title I of Ecuador's
*Código del Trabajo* (Codificación No. 2005-017, updated through Suplemento del Registro
Oficial No. 286, 18-V-2026).
Pure law: zero exogenous economic models.
-/

namespace EcuadorLaborLaw.Corpus.TituloI_Cap4_5

/-! ## Capítulo IV: De las obligaciones del empleador y del trabajador -/

/-- Art. 42.- Obligaciones del empleador (incluye numerales 1–38 con duplicación del num. 10). -/
def art42 : ArticleRecord := {
  id := "42"
  artNum := 42
  titulo := "Título I"
  heading := "Obligaciones del empleador"
  status := .reformado "Ley 2006-28 (R.O. 198, 30-I-2006); Leyes R.O. 483-3S (2015), R.O. 116-S (2017), R.O. 175-S (2018), R.O. 222-S y 242-S (2023), R.O. 559-S (16-V-2024) y R.O. 64-5S (20-VI-2025)"
  category := .obligacionEmpleador
  summary := "Enumera 38 obligaciones patronales (numeral 10 duplicado): salario, higiene, comisariato (>=10), trabajador social (>=100), cuota 4% discapacidad (>=25, multa 10 SBU), multa IESS 1 SMVG y ajustes por enfermedades raras."
  monetaryUnit := .sbuMultiple 100000
  threshold := some {
    metric := "headcount"
    cutoff := 10
    isHeadcountNotFTE := true
    description := "Múltiples umbrales por cabeza (no ETC): >=10 comisariato ($4-$20/día), >=15 becas (2%), >=25 discapacidad (4%), >=50 comedor (>2 km), >=100 trabajador social (+1 c/300 desde 300)."
  }
  citesCT := ["38", "122"]
}

/-- Art. 42.1.- Prácticas prohibidas en la contratación de personal. -/
def art42_1 : ArticleRecord := {
  id := "42.1"
  artNum := 42
  titulo := "Título I"
  heading := "Prácticas prohibidas en la contratación de personal"
  status := .reformado "Agregado por Art. 22 Ley s/n (R.O. 234-S, 20-I-2023)"
  category := .prohibicionEmpleador
  summary := "Prohíbe exigir en selección requisitos distintos a competencias y capacidades del puesto o hacer preguntas discriminatorias del Art. 19; datos personales solo pueden solicitarse tras la contratación."
  monetaryUnit := .none
  threshold := none
  citesCT := ["19"]
}

/-- Art. 42.2.- Reglas para la capacitación. -/
def art42_2 : ArticleRecord := {
  id := "42.2"
  artNum := 42
  titulo := "Título I"
  heading := "Reglas para la capacitación"
  status := .reformado "Agregado por Art. 1 Ley Orgánica Reformatoria Discriminación por Edad (R.O. 38-7S, 14-V-2025)"
  category := .obligacionEmpleador
  summary := "Obliga a capacitar a toda la nómina (mínimo 10 horas) en ambiente laboral y prevención de acoso, violencia y discriminación por edad, notificando inicio y fin al ente rector."
  monetaryUnit := .none
  threshold := some {
    metric := "hours_training"
    cutoff := 10
    isHeadcountNotFTE := false
    description := "Mínimo 10 horas de capacitación para todas las personas trabajadoras en nómina."
  }
  citesCT := []
}

/-- Art. 42.3.- Obligación (trabajadores mayores de 40 años). -/
def art42_3 : ArticleRecord := {
  id := "42.3"
  artNum := 42
  titulo := "Título I"
  heading := "Obligación (contratación de trabajadores mayores de 40 años)"
  status := .reformado "Agregado por Art. 2 Ley Orgánica Reformatoria Discriminación por Edad (R.O. 38-7S, 14-V-2025)"
  category := .obligacionEmpleador
  summary := "Exige 1 trabajador >40 años si hay 25 trabajadores y 1% de nómina si >25, pero el inciso 2 fija piso mínimo del 4%: contradicción textual interna entre 1% y 4%."
  monetaryUnit := .none
  threshold := some {
    metric := "headcount"
    cutoff := 25
    isHeadcountNotFTE := true
    description := "Desde 25 trabajadores (1 trabajador >40 años; si >25, inc. 1 dice 1% pero inc. 2 impone piso de 4%; por cabeza, no ETC)."
  }
  citesCT := []
}

/-- Art. 42.4.- Sanción por incumplimiento del Art. 42.3. -/
def art42_4 : ArticleRecord := {
  id := "42.4"
  artNum := 42
  titulo := "Título I"
  heading := "Sanción (incumplimiento contratación mayores de 40 años)"
  status := .reformado "Agregado por Art. 3 Ley Orgánica Reformatoria Discriminación por Edad (R.O. 38-7S, 14-V-2025)"
  category := .sancionMulta
  summary := "Sanciona el incumplimiento del Art. 42.3 con multa diaria nominal fija de diez a veinte dólares ($10 a $20) hasta que el empleador cumpla su obligación."
  monetaryUnit := .usdFixed 1000
  threshold := none
  citesCT := ["42.3"]
}

/-- Art. 43.- Derechos de los trabajadores llamados al servicio militar obligatorio. -/
def art43 : ArticleRecord := {
  id := "43"
  artNum := 43
  titulo := "Título I"
  heading := "Derechos de los trabajadores llamados al servicio militar obligatorio"
  status := .vigente
  category := .derechoBeneficio
  summary := "Conserva el cargo durante el servicio militar (reincorporación hasta 30 días tras licenciamiento) con pago de 100% el 1.er mes, 50% el 2.º y 25% el 3.º; sanciona con 30–90 días de prisión o multa."
  monetaryUnit := .wageMultiple 10000
  threshold := some {
    metric := "days"
    cutoff := 30
    isHeadcountNotFTE := false
    description := "Plazo de 30 días desde el licenciamiento para reincorporarse al puesto; pago salarial escalonado meses 1–3."
  }
  citesCT := []
}

/-- Art. 44.- Prohibiciones al empleador. -/
def art44 : ArticleRecord := {
  id := "44"
  artNum := 44
  titulo := "Título I"
  heading := "Prohibiciones al empleador"
  status := .reformado "Ley s/n (R.O. 116-S, 9-XI-2017); Ley s/n (R.O. 559-S, 16-V-2024); Ley Discriminación por Edad (R.O. 38-7S, 14-V-2025)"
  category := .prohibicionEmpleador
  summary := "Prohíbe multas sin reglamento o >10% salarial, interés en anticipos, suspensión laboral, acoso/violencia, límites de edad en avisos o ascensos, exigir pólizas y despido por edad; reincidencia duplica multas."
  monetaryUnit := .wageMultiple 1000
  threshold := none
  citesCT := []
}

/-- Art. 45.- Obligaciones del trabajador. -/
def art45 : ArticleRecord := {
  id := "45"
  artNum := 45
  titulo := "Título I"
  heading := "Obligaciones del trabajador"
  status := .vigente
  category := .obligacionTrabajador
  summary := "Obliga a trabajar con esmero, conservar útiles (sin responder por deterioro normal o fuerza mayor), auxiliar en siniestros inminentes con recargo legal, guardar secretos y acatar medidas higiénicas."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 46.- Prohibiciones al trabajador. -/
def art46 : ArticleRecord := {
  id := "46"
  artNum := 46
  titulo := "Título I"
  heading := "Prohibiciones al trabajador"
  status := .reformado "Ley s/n (R.O. 116-S, 9-XI-2017); Ley Orgánica Reformatoria Discriminación por Edad (R.O. 38-7S, 14-V-2025)"
  category := .prohibicionTrabajador
  summary := "Prohíbe poner en peligro la seguridad, embriaguez, portar armas, competencia desleal, abandono sin causa y acoso laboral; faculta a postulantes discriminados por edad a exigir respuesta motivada."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 46.1.- Violencia y acoso. -/
def art46_1 : ArticleRecord := {
  id := "46.1"
  artNum := 46
  titulo := "Título I"
  heading := "Violencia y acoso"
  status := .inconstitucionalParcial "Sustituido por Art. 2 Cap. I Ley s/n (R.O. 559-S, 16-V-2024); Sentencia CC No. 99-22-IN/26 (R.O. E.C. 212, 9-IV-2026) declara inconstitucionalidad aditiva del inciso 2"
  category := .prohibicionEmpleador
  summary := "Define violencia y acoso laboral (única vez o reiterado, incluso no desconexión digital); cambio de ocupación sin autorización escrita es violencia; CC Sent. 99-22-IN/26 declaró inconstitucionalidad aditiva en inc. 2."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-! ## Capítulo V: De la duración máxima de la jornada de trabajo, de los descansos obligatorios y de las vacaciones -/

/-- Art. 47.- De la jornada máxima. -/
def art47 : ArticleRecord := {
  id := "47"
  artNum := 47
  titulo := "Título I"
  heading := "De la jornada máxima"
  status := .vigente
  category := .jornadaDescanso
  summary := "Fija la jornada máxima en 8 horas diarias y 40 horas semanales; en el subsuelo el máximo efectivo es de 6 horas diarias, prorrogable solo por 1 hora adicional con los recargos correspondientes."
  monetaryUnit := .none
  threshold := some {
    metric := "hours_week"
    cutoff := 40
    isHeadcountNotFTE := false
    description := "Jornada ordinaria máxima: 8h/día y 40h/semana (6h/día en subsuelo + máx. 1h adicional)."
  }
  citesCT := []
}

/-- Art. 47.1.- Reducción excepcional de la jornada de trabajo. -/
def art47_1 : ArticleRecord := {
  id := "47.1"
  artNum := 47
  titulo := "Título I"
  heading := "Reducción excepcional de la jornada de trabajo"
  status := .reformado "Agregado por Art. 4 Ley s/n (R.O. 720-S, 28-III-2016)"
  category := .jornadaDescanso
  summary := "Permite reducir la jornada por acuerdo y autorización del MDT hasta 30 h/semana por máx. 6 meses (renovable 6 meses); aportes al IESS e indemnizaciones mantienen base de 8 h/día y limita dividendos."
  monetaryUnit := .none
  threshold := some {
    metric := "hours_week"
    cutoff := 30
    isHeadcountNotFTE := false
    description := "Piso de jornada reducida excepcional: 30 h/semana por hasta 6 meses (+6 meses de renovación)."
  }
  citesCT := ["47"]
}

/-- Art. 47.2.- Jornada prolongada de trabajo. -/
def art47_2 : ArticleRecord := {
  id := "47.2"
  artNum := 47
  titulo := "Título I"
  heading := "Jornada prolongada de trabajo"
  status := .reformado "Agregado por Art. 4 Ley s/n (R.O. 720-S, 28-III-2016)"
  category := .jornadaDescanso
  summary := "Autoriza pactar por escrito jornadas diarias superiores a 8 horas distribuidas en 5 días laborables, sin exceder 40 horas semanales ni 10 horas diarias; el exceso se paga conforme al Art. 55."
  monetaryUnit := .none
  threshold := some {
    metric := "hours_day"
    cutoff := 10
    isHeadcountNotFTE := false
    description := "Tope de jornada prolongada irregular: máximo 10 horas/día y 40 horas/semana en 5 días."
  }
  citesCT := ["55"]
}

/-- Art. 48.- Jornada especial. -/
def art48 : ArticleRecord := {
  id := "48"
  artNum := 48
  titulo := "Título I"
  heading := "Jornada especial"
  status := .vigente
  category := .jornadaDescanso
  summary := "Comisiones sectoriales determinan industrias de jornada reducida; la jornada de trabajo para adolescentes no podrá exceder de 6 horas diarias durante un máximo de 5 días a la semana."
  monetaryUnit := .none
  threshold := some {
    metric := "hours_day"
    cutoff := 6
    isHeadcountNotFTE := false
    description := "Jornada máxima para adolescentes: 6 horas diarias durante máximo 5 días por semana (30h/semana)."
  }
  citesCT := []
}

/-- Art. 49.- Jornada nocturna. -/
def art49 : ArticleRecord := {
  id := "49"
  artNum := 49
  titulo := "Título I"
  heading := "Jornada nocturna"
  status := .vigente
  category := .jornadaDescanso
  summary := "Define jornada nocturna entre las 19H00 y las 06H00 del día siguiente, con igual duración y remuneración que la diurna aumentada en un veinticinco por ciento (25%)."
  monetaryUnit := .wageMultiple 2500
  threshold := none
  citesCT := []
}

/-- Art. 50.- Límite de jornada y descanso forzosos. -/
def art50 : ArticleRecord := {
  id := "50"
  artNum := 50
  titulo := "Título I"
  heading := "Límite de jornada y descanso forzosos"
  status := .vigente
  category := .jornadaDescanso
  summary := "Limita las jornadas obligatorias a 5 en la semana (40 horas hebdomadarias); sábados y domingos son de descanso forzoso, o tiempo equivalente por acuerdo si la labor no puede interrumpirse."
  monetaryUnit := .none
  threshold := some {
    metric := "days_week"
    cutoff := 5
    isHeadcountNotFTE := false
    description := "Máximo 5 jornadas (40 horas) semanales; sábado y domingo de descanso forzoso."
  }
  citesCT := []
}

/-- Art. 51.- Duración del descanso. -/
def art51 : ArticleRecord := {
  id := "51"
  artNum := 51
  titulo := "Título I"
  heading := "Duración del descanso"
  status := .vigente
  category := .jornadaDescanso
  summary := "El descanso semanal forzoso se gozará simultáneamente o por turnos según la índole de las labores y comprenderá un mínimo de cuarenta y ocho horas consecutivas."
  monetaryUnit := .none
  threshold := some {
    metric := "hours_rest"
    cutoff := 48
    isHeadcountNotFTE := false
    description := "Descanso semanal obligatorio mínimo de 48 horas consecutivas."
  }
  citesCT := []
}

/-- Art. 52.- Trabajo en sábados y domingos. -/
def art52 : ArticleRecord := {
  id := "52"
  artNum := 52
  titulo := "Título I"
  heading := "Trabajo en sábados y domingos"
  status := .vigente
  category := .jornadaDescanso
  summary := "Solo autoriza labor en sábado o domingo por peligro grave/fuerza mayor (con aviso al inspector dentro de 24 horas bajo multa del Art. 628) o por necesidades técnicas o de interés público ininterrumpibles."
  monetaryUnit := .none
  threshold := some {
    metric := "hours"
    cutoff := 24
    isHeadcountNotFTE := false
    description := "Plazo de 24 horas para comunicar al inspector el trabajo emergente en fin de semana."
  }
  citesCT := ["628"]
}

/-- Art. 53.- Descanso semanal remunerado. -/
def art53 : ArticleRecord := {
  id := "53"
  artNum := 53
  titulo := "Título I"
  heading := "Descanso semanal remunerado"
  status := .vigente
  category := .jornadaDescanso
  summary := "El descanso semanal forzoso se paga con remuneración íntegra equivalente a 2 días; para trabajadores a destajo se calcula con el promedio de lunes a viernes sin ser inferior al mínimo."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 54.- Pérdida de la remuneración. -/
def art54 : ArticleRecord := {
  id := "54"
  artNum := 54
  titulo := "Título I"
  heading := "Pérdida de la remuneración"
  status := .vigente
  category := .jornadaDescanso
  summary := "Falta injustificada de media jornada reduce pago semanal a 6 días y de jornada completa (o dos medias) a 5 días, salvo autorización, enfermedad, calamidad o fuerza mayor; prohíbe multar por faltas."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 55.- Remuneración por horas suplementarias y extraordinarias. -/
def art55 : ArticleRecord := {
  id := "55"
  artNum := 55
  titulo := "Título I"
  heading := "Remuneración por horas suplementarias y extraordinarias"
  status := .vigente
  category := .jornadaDescanso
  summary := "Limita horas suplementarias a 4/día y 12/semana con convenio y autorización; recargo de 50% hasta 24H00, 100% entre 24H00–06H00 y 100% en sábado o domingo."
  monetaryUnit := .wageMultiple 5000
  threshold := some {
    metric := "hours_week"
    cutoff := 12
    isHeadcountNotFTE := false
    description := "Tope de horas suplementarias: máximo 4 horas/día y 12 horas/semana."
  }
  citesCT := ["47", "49"]
}

/-- Art. 56.- Prohibición. -/
def art56 : ArticleRecord := {
  id := "56"
  artNum := 56
  titulo := "Título I"
  heading := "Prohibición"
  status := .vigente
  category := .prohibicionEmpleador
  summary := "Prohíbe estipular ni aun por contrato una duración diaria mayor a la fijada en el Art. 55, salvo emergencia del Art. 52 num. 1 dando aviso dentro de 24 horas bajo igual sanción."
  monetaryUnit := .none
  threshold := none
  citesCT := ["52", "55"]
}

/-- Art. 57.- División de la jornada. -/
def art57 : ArticleRecord := {
  id := "57"
  artNum := 57
  titulo := "Título I"
  heading := "División de la jornada"
  status := .reformado "Sustituido por Art. 2 Ley s/n (R.O. 242-S, 1-II-2023)"
  category := .jornadaDescanso
  summary := "La jornada ordinaria puede dividirse en dos partes previo acuerdo, con un reposo mínimo de 30 minutos y hasta de 2 horas después de las cuatro primeras horas de labor."
  monetaryUnit := .none
  threshold := some {
    metric := "minutes_rest"
    cutoff := 30
    isHeadcountNotFTE := false
    description := "Reposo mínimo de 30 minutos y máximo de 120 minutos tras las primeras 4 horas de labor."
  }
  citesCT := []
}

/-- Art. 58.- Funciones de confianza. -/
def art58 : ArticleRecord := {
  id := "58"
  artNum := 58
  titulo := "Título I"
  heading := "Funciones de confianza"
  status := .reformado "Reformado por Art. 3 Ley s/n (R.O. 242-S, 1-II-2023)"
  category := .jornadaDescanso
  summary := "Excluye de recargo suplementario a funciones de confianza/dirección, agentes sin horario fijo y guardianes residentes con contrato escrito; el juez verifica legalidad aun sin impugnación."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 59.- Indemnización al empleador. -/
def art59 : ArticleRecord := {
  id := "59"
  artNum := 59
  titulo := "Título I"
  heading := "Indemnización al empleador"
  status := .vigente
  category := .obligacionTrabajador
  summary := "Si el trabajador deja de laborar sin justa causa las 8 horas ordinarias pierde la parte proporcional de remuneración; si paraliza labores urgentes por su culpa probada, debe indemnizar perjuicios."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 60.- Recuperación de horas de trabajo. -/
def art60 : ArticleRecord := {
  id := "60"
  artNum := 60
  titulo := "Título I"
  heading := "Recuperación de horas de trabajo"
  status := .vigente
  category := .jornadaDescanso
  summary := "Por interrupción imprevista o fuerza mayor, el empleador abona remuneración y puede recuperar horas (previa autorización del inspector) aumentando hasta 3 h/día sin recargo, salvo retener al personal en planta."
  monetaryUnit := .none
  threshold := some {
    metric := "hours_day"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "Recuperación máxima de hasta 3 horas adicionales por día sin recargo."
  }
  citesCT := ["55"]
}

/-- Art. 61.- Cómputo de trabajo efectivo. -/
def art61 : ArticleRecord := {
  id := "61"
  artNum := 61
  titulo := "Título I"
  heading := "Cómputo de trabajo efectivo"
  status := .vigente
  category := .definicion
  summary := "Para el cómputo de las ocho horas, se considera trabajo efectivo aquel tiempo en que el trabajador se halle a disposición de sus superiores o del empleador cumpliendo órdenes suyas."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 62.- Trabajo en días y horas de descanso obligatorio. -/
def art62 : ArticleRecord := {
  id := "62"
  artNum := 62
  titulo := "Título I"
  heading := "Trabajo en días y horas de descanso obligatorio"
  status := .vigente
  category := .prohibicionEmpleador
  summary := "En días y horas de descanso obligatorio el empleador no puede exigir labor alguna, ni aun a destajo, exceptuándose los casos contemplados en el Art. 52."
  monetaryUnit := .none
  threshold := none
  citesCT := ["52"]
}

/-- Art. 63.- Exhibición de horarios de labor. -/
def art63 : ArticleRecord := {
  id := "63"
  artNum := 63
  titulo := "Título I"
  heading := "Exhibición de horarios de labor"
  status := .vigente
  category := .obligacionEmpleador
  summary := "Obliga a exhibir en lugar visible horarios y turnos; en reemplazos continuos el trabajador debe conocer desde la víspera las horas fijas de su turno o tiene derecho a cobro por horas de espera."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 64.- Reglamento interno. -/
def art64 : ArticleRecord := {
  id := "64"
  artNum := 64
  titulo := "Título I"
  heading := "Reglamento interno"
  status := .vigente
  category := .obligacionEmpleador
  summary := "Establecimientos colectivos deben aprobar horario y reglamento interno ante la Dirección Regional del Trabajo (sin aprobación no surten efecto desfavorable); modificable si lo pide >50% de trabajadores."
  monetaryUnit := .none
  threshold := some {
    metric := "percent_workforce"
    cutoff := 50
    isHeadcountNotFTE := true
    description := "Más del 50% de los trabajadores de la empresa puede solicitar revisión y reforma del reglamento interno."
  }
  citesCT := []
}

/-- Art. 65.- Días de descanso obligatorio. -/
def art65 : ArticleRecord := {
  id := "65"
  artNum := 65
  titulo := "Título I"
  heading := "Días de descanso obligatorio"
  status := .reformado "Reformado por Art. 1 Ley s/n (R.O. 906-S, 20-XII-2016)"
  category := .jornadaDescanso
  summary := "Fija 11 feriados nacionales (1 ene, viernes santo, 1 y 24 may, 10 ago, 9 oct, 2 y 3 nov, 25 dic, lunes y martes carnaval) y traslados a lunes o viernes salvo 1 ene, 25 dic y martes de carnaval."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 66.- Jornada que se considerará realizada. -/
def art66 : ArticleRecord := {
  id := "66"
  artNum := 66
  titulo := "Título I"
  heading := "Jornada que se considerará realizada"
  status := .vigente
  category := .jornadaDescanso
  summary := "En los feriados del Art. 65 la jornada se considera realizada para efectos de pago siempre que no coincida con el descanso semanal, incluyendo trabajadores a destajo según el Art. 93."
  monetaryUnit := .none
  threshold := none
  citesCT := ["65", "93"]
}

/-- Art. 67.- Pago en caso de licenciamiento. -/
def art67 : ArticleRecord := {
  id := "67"
  artNum := 67
  titulo := "Título I"
  heading := "Pago en caso de licenciamiento"
  status := .vigente
  category := .obligacionEmpleador
  summary := "Si el empleador licencia al personal por fiesta no prevista en el Art. 65, deberá pagar la remuneración de ese día como trabajado salvo convenio expreso de suspensión."
  monetaryUnit := .none
  threshold := none
  citesCT := ["65"]
}

/-- Art. 68.- Prohibición de trabajo. -/
def art68 : ArticleRecord := {
  id := "68"
  artNum := 68
  titulo := "Título I"
  heading := "Prohibición de trabajo"
  status := .vigente
  category := .jornadaDescanso
  summary := "Prohíbe el trabajo público por cuenta propia en fábricas, talleres y comercios durante días de descanso obligatorio, salvo excepciones del Art. 52 y regulación de boticas, farmacias y droguerías."
  monetaryUnit := .none
  threshold := none
  citesCT := ["52"]
}

/-- Art. 69.- Vacaciones anuales. -/
def art69 : ArticleRecord := {
  id := "69"
  artNum := 69
  titulo := "Título I"
  heading := "Vacaciones anuales"
  status := .vigente
  category := .derechoBeneficio
  summary := "Otorga 15 días ininterrumpidos de vacaciones anuales pagadas por adelantado; >5 años da +1 día por año excedente (tope +15 días); <16 años tienen 20 días y de 16–18 años, 18 días."
  monetaryUnit := .none
  threshold := some {
    metric := "years_service"
    cutoff := 5
    isHeadcountNotFTE := false
    description := "Más de 5 años en la empresa suma +1 día/año (máximo +15 días = 30 días totales); <16 años: 20d, 16–17 años: 18d."
  }
  citesCT := []
}

/-- Art. 70.- Facultad del empleador. -/
def art70 : ArticleRecord := {
  id := "70"
  artNum := 70
  titulo := "Título I"
  heading := "Facultad del empleador"
  status := .vigente
  category := .derechoBeneficio
  summary := "Atribuye al empleador la elección entre conceder los días adicionales de vacaciones por antigüedad o pagarlos en dinero; beneficio vigente desde el 2 de noviembre de 1964."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 71.- Liquidación para pago de vacaciones. -/
def art71 : ArticleRecord := {
  id := "71"
  artNum := 71
  titulo := "Título I"
  heading := "Liquidación para pago de vacaciones"
  status := .vigente
  category := .derechoBeneficio
  summary := "Liquida el pago vacacional como la veinticuatroava parte (1/24) de lo percibido en el año completo (ordinarias, suplementarias, extraordinarias y accesorias normales del Art. 95), o proporcional al salir."
  monetaryUnit := .none
  threshold := none
  citesCT := ["95"]
}

/-- Art. 72.- Vacaciones anuales irrenunciables. -/
def art72 : ArticleRecord := {
  id := "72"
  artNum := 72
  titulo := "Título I"
  heading := "Vacaciones anuales irrenunciables"
  status := .vigente
  category := .derechoBeneficio
  summary := "Declara las vacaciones anuales derecho irrenunciable no compensable en dinero; prohíbe terminar el contrato sin haberlas gozado, salvo el supuesto del Art. 74."
  monetaryUnit := .none
  threshold := none
  citesCT := ["74"]
}

/-- Art. 73.- Fijación del período vacacional. -/
def art73 : ArticleRecord := {
  id := "73"
  artNum := 73
  titulo := "Título I"
  heading := "Fijación del período vacacional"
  status := .vigente
  category := .obligacionEmpleador
  summary := "El período de vacaciones constará en el contrato; sin contrato escrito o señalamiento, el empleador debe notificarlo al trabajador con tres meses de anticipación."
  monetaryUnit := .none
  threshold := some {
    metric := "months_notice"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "Preaviso de 3 meses si no hay contrato escrito o señalamiento de fecha vacacional."
  }
  citesCT := []
}

/-- Art. 74.- Postergación de vacación por el empleador. -/
def art74 : ArticleRecord := {
  id := "74"
  artNum := 74
  titulo := "Título I"
  heading := "Postergación de vacación por el empleador"
  status := .vigente
  category := .derechoBeneficio
  summary := "En labores técnicas o de confianza difíciles de reemplazar, el empleador puede negar la vacación de un año para acumularla al siguiente; si el trabajador sale sin gozarla, se paga con 100% de recargo."
  monetaryUnit := .wageMultiple 10000
  threshold := none
  citesCT := []
}

/-- Art. 75.- Acumulación de vacaciones. -/
def art75 : ArticleRecord := {
  id := "75"
  artNum := 75
  titulo := "Título I"
  heading := "Acumulación de vacaciones"
  status := .vigente
  category := .derechoBeneficio
  summary := "Faculta al trabajador a no hacer uso de sus vacaciones hasta por tres años consecutivos, a fin de acumularlas y gozarlas en el cuarto año."
  monetaryUnit := .none
  threshold := some {
    metric := "years"
    cutoff := 3
    isHeadcountNotFTE := false
    description := "Acumulación voluntaria de vacaciones hasta por 3 años consecutivos para el 4.º año."
  }
  citesCT := []
}

/-- Art. 76.- Compensación por vacaciones. -/
def art76 : ArticleRecord := {
  id := "76"
  artNum := 76
  titulo := "Título I"
  heading := "Compensación por vacaciones"
  status := .vigente
  category := .derechoBeneficio
  summary := "Si el trabajador no hubiere gozado de las vacaciones tendrá derecho al equivalente de las remuneraciones del tiempo no gozado, sin recargo, liquidado conforme al Art. 71."
  monetaryUnit := .none
  threshold := none
  citesCT := ["71"]
}

/-- Art. 77.- Reemplazo del trabajador que maneja fondos. -/
def art77 : ArticleRecord := {
  id := "77"
  artNum := 77
  titulo := "Título I"
  heading := "Reemplazo del trabajador que maneja fondos"
  status := .vigente
  category := .derechoBeneficio
  summary := "Quien maneja fondos puede dejar reemplazo durante sus vacaciones bajo responsabilidad solidaria y aceptación del empleador; si éste designa a otra persona, cesa la responsabilidad del titular."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-- Art. 78.- Derechos de profesores particulares. -/
def art78 : ArticleRecord := {
  id := "78"
  artNum := 78
  titulo := "Título I"
  heading := "Derechos de profesores particulares"
  status := .vigente
  category := .modalidadEspecial
  summary := "Los profesores de establecimientos particulares de educación gozan de vacaciones y demás derechos previstos en leyes especiales en todo cuanto les fuere favorable."
  monetaryUnit := .none
  threshold := none
  citesCT := []
}

/-! ## Executable Legal Rules (Arts. 42–78 CT) -/

/-- Art. 42 num. 4 CT: Cafeteria required when headcount >= 50 and distance > 2000 meters (2 km). -/
def rule_art42_cafeteriaRequired (headcount distMeters : Nat) : Bool :=
  50 ≤ headcount && 2000 < distMeters

/-- Art. 42 num. 5 CT: Elementary school required when >= 20 school-age children and distance > 2000 m. -/
def rule_art42_schoolRequired (schoolAgeChildren distMeters : Nat) : Bool :=
  20 ≤ schoolAgeChildren && 2000 < distMeters

/-- Art. 42 num. 6 CT: Commissary required when headcount >= 10. -/
def rule_art42_commissaryRequired (headcount : Nat) : Bool :=
  10 ≤ headcount

/-- Art. 42 num. 6 CT: Frozen nominal daily commissary fine range is $4.00 to $20.00 (400–2000 cents). -/
def rule_art42_commissaryDailyFineInRange (fineCents : Cents) : Bool :=
  400 ≤ fineCents && fineCents ≤ 2000

/-- Art. 42 num. 9 CT: Paid voting leave cannot exceed 4 hours. -/
def rule_art42_votingLeaveValid (hours : Nat) : Bool :=
  hours ≤ 4

/-- Art. 42 num. 19 CT: 50% wage during non-occupational illness up to 2 months/year without IESS coverage. -/
def rule_art42_nonOccSickPay (monthlyWageCents : Cents) (months : Nat) : Cents :=
  (monthlyWageCents / 2) * min months 2

/-- Art. 42 num. 23 CT: 50% of disciplinary contract fines go to the worker's association. -/
def rule_art42_associationFineShare (fineCents : Cents) : Cents :=
  fineCents / 2

/-- Art. 42 num. 24 CT: Titled social worker requirement (>= 100 workers -> 1; >= 300 -> +1 per 300 excess). -/
def rule_art42_socialWorkersRequired (headcount : Nat) : Nat :=
  if headcount < 100 then 0
  else if headcount < 300 then 1
  else 1 + (headcount - 300) / 300

/-- Art. 42 num. 27 CT: Scholarship eligibility (>= 15 workers, > 5 career years, >= 2 firm years). -/
def rule_art42_scholarshipEligible (headcount totalCareerYears firmYears : Nat) : Bool :=
  15 ≤ headcount && 5 < totalCareerYears && 2 ≤ firmYears

/-- Art. 42 num. 27 CT: Maximum scholars capped at 2% of total headcount. -/
def rule_art42_maxScholars (headcount : Nat) : Nat :=
  (headcount * 2) / 100

/-- Art. 42 num. 30 CT: 3 paid days bereavement leave (spouse/partner or 2nd-degree kin). -/
def rule_art42_bereavementLeaveDays : Nat := 3

/-- Art. 42 num. 31 CT: 15-day IESS entry-notice deadline from first day of work. -/
def rule_art42_iessEntryNoticeDays : Nat := 15

/-- Art. 42 num. 32 CT: Legacy fine of 1 SMVG ($4.00 = 400 cents) for not displaying IESS planillas. -/
def rule_art42_iessPlanillaFine_smvg : Cents := dollars 4

/-- Art. 42 num. 33 CT: Disability hiring quota (>= 25 workers; year 1 -> 1 person, steady state year >= 5 -> 4%). -/
def rule_art42_disabilityQuota (headcount implementationYear : Nat) : Nat :=
  if headcount < 25 then 0
  else if implementationYear ≤ 1 then 1
  else
    let pct := min (implementationYear - 1) 4
    (headcount * pct) / 100

/-- Art. 42 num. 33 CT: Monthly disability-quota fine (10× SBU private; 1× SBU public appointing authority). -/
def rule_art42_disabilityMonthlyFine (sbuCents : Cents) (isPublicEntity : Bool) : Cents :=
  if isPublicEntity then sbuCents else 10 * sbuCents

/-- Art. 42.2 lit. c CT: Minimum 10 hours of training for all payroll workers. -/
def rule_art42_2_trainingCompliant (hours : Nat) : Bool :=
  10 ≤ hours

/-- Art. 42.3 inc. 1 CT (literal): 1 worker >40 at 25 headcount, then 1% of payroll when >25. -/
def rule_art42_3_para1Literal (headcount : Nat) : Nat :=
  if headcount < 25 then 0
  else if headcount = 25 then 1
  else headcount / 100

/-- Art. 42.3 inc. 2 CT (4% floor): Minimum 4% of workforce (>40 years old) from 25 workers upward. -/
def rule_art42_3_withPara2Floor (headcount : Nat) : Nat :=
  if headcount < 25 then 0
  else max 1 ((headcount * 4) / 100)

/-- Art. 42.4 CT: Frozen nominal daily fine range ($10.00–$20.00/day = 1000–2000 cents). -/
def rule_art42_4_dailyFineInRange (fineCents : Cents) : Bool :=
  1000 ≤ fineCents && fineCents ≤ 2000

/-- Art. 43 CT: Military service pay schedule (month 1 = 100%, month 2 = 50%, month 3 = 25%). -/
def rule_art43_militaryPayCents (monthlyWageCents monthIdx : Nat) : Cents :=
  if monthIdx = 1 then monthlyWageCents
  else if monthIdx = 2 then monthlyWageCents / 2
  else if monthIdx = 3 then monthlyWageCents / 4
  else 0

/-- Art. 43 num. 2 CT: 30-day deadline after discharge to reclaim former position. -/
def rule_art43_reinstatementWindowDays : Nat := 30

/-- Art. 44 lit. b CT: Employer fine deductions capped at 10% (1000 bps) of remuneration. -/
def rule_art44_maxFineDeductionCents (remunerationCents : Cents) : Cents :=
  applyBps remunerationCents 1000

/-- Art. 44 final paragraph CT: Recidivism doubles statutory fines. -/
def rule_art44_recidivismFine (baseFineCents : Cents) : Cents :=
  2 * baseFineCents

/-- Art. 47 CT: Maximum daily ordinary hours (8h surface, 6h subsurface) and 40h weekly cap. -/
def rule_art47_maxDailyHours (isSubsurface : Bool) : Nat :=
  if isSubsurface then 6 else 8

def rule_art47_maxWeeklyHours : Nat := 40

/-- Art. 47.1 CT: Exceptional reduced workweek (>= 30h/week, up to 12 months total). -/
def rule_art47_1_reducedWorkweekValid (weeklyHours totalMonths : Nat) : Bool :=
  30 ≤ weeklyHours && weeklyHours ≤ 40 && totalMonths ≤ 12

/-- Art. 47.2 CT: Prolonged irregular workweek (<= 10h/day and <= 40h/week over 5 days). -/
def rule_art47_2_prolongedShiftValid (dailyHours weeklyHours : Nat) : Bool :=
  dailyHours ≤ 10 && weeklyHours ≤ 40

/-- Art. 48 CT: Adolescent maximum daily (6h) and weekly (30h over 5 days) hours. -/
def rule_art48_adolescentValid (dailyHours daysPerWeek : Nat) : Bool :=
  dailyHours ≤ 6 && daysPerWeek ≤ 5

/-- Art. 49 CT: Night shift (19H00–06H00) carries +25% surcharge over daytime hourly rate. -/
def rule_art49_nightHourlyCents (dayHourlyCents : Cents) : Cents :=
  dayHourlyCents + applyBps dayHourlyCents 2500

/-- Art. 51 CT: Minimum 48 consecutive hours of weekly rest. -/
def rule_art51_minWeeklyRestHours : Nat := 48

/-- Art. 52 num. 1 CT: 24-hour deadline to notify labor inspector of emergency weekend work. -/
def rule_art52_emergencyNoticeHours : Nat := 24

/-- Art. 54 CT: Paid days in week after unjustified absences (0 half-days -> 7, 1 -> 6, 2 -> 5). -/
def rule_art54_paidDaysInWeek (missedHalfDays : Nat) : Nat :=
  if missedHalfDays = 0 then 7
  else if missedHalfDays = 1 then 6
  else 5

/-- Art. 55 CT: Supplemental hours capped at 4h/day and 12h/week. -/
def rule_art55_supplementalHoursValid (dailySupp weeklySupp : Nat) : Bool :=
  dailySupp ≤ 4 && weeklySupp ≤ 12

/-- Art. 55 CT: Overtime hourly pay (+50% up to 24H00; +100% 24H00–06H00 or Sat/Sun). -/
def rule_art55_hourlyPayCents (baseHourlyCents : Cents) (isWeekendOrLateNight : Bool) : Cents :=
  if isWeekendOrLateNight then 2 * baseHourlyCents
  else baseHourlyCents + applyBps baseHourlyCents 5000

/-- Art. 57 CT: Split-shift rest break must be between 30 and 120 minutes after first 4h. -/
def rule_art57_breakMinutesValid (breakMinutes : Nat) : Bool :=
  30 ≤ breakMinutes && breakMinutes ≤ 120

/-- Art. 60 CT: Recovery of lost hours capped at 3 extra hours/day without surcharge. -/
def rule_art60_recoveryHoursValid (extraDailyHours : Nat) : Bool :=
  extraDailyHours ≤ 3

/-- Art. 64 CT: >50% of workers required to petition revision of approved internal rules. -/
def rule_art64_revisionPetitionValid (petitioners totalWorkers : Nat) : Bool :=
  totalWorkers < petitioners * 2

/-- Art. 65 CT: 11 mandatory national civic holidays per year. -/
def rule_art65_nationalHolidaysCount : Nat := 11

/-- Art. 69 CT: Annual vacation days by worker age and years of service in the firm. -/
def rule_art69_vacationDays (ageYears serviceYears : Nat) : Nat :=
  if ageYears < 16 then 20
  else if ageYears < 18 then 18
  else
    let extra := if 5 < serviceYears then min (serviceYears - 5) 15 else 0
    15 + extra

/-- Art. 71 CT: Annual vacation pay equals 1/24 of total annual gross remuneration. -/
def rule_art71_annualVacationPayCents (annualGrossCents : Cents) : Cents :=
  annualGrossCents / 24

/-- Art. 73 CT: 3-month advance notice required when vacation schedule is not in writing. -/
def rule_art73_noticeMonths : Nat := 3

/-- Art. 74 vs Art. 76 CT: Unenjoyed vacation pay carries +100% surcharge if employer denied under Art. 74. -/
def rule_art74_employerPostponedUnenjoyedPay (vacationBaseCents : Cents) : Cents :=
  2 * vacationBaseCents

def rule_art76_ordinaryUnenjoyedPay (vacationBaseCents : Cents) : Cents :=
  vacationBaseCents

/-- Art. 75 CT: Worker may accumulate vacations up to 3 consecutive years (taken in 4th year). -/
def rule_art75_maxAccumulationYears : Nat := 3

/-- Complete ordered list of all 44 articles in Título I, Capítulos IV–V (Arts. 42–78). -/
def articles : List ArticleRecord :=
  [ art42, art42_1, art42_2, art42_3, art42_4, art43, art44, art45, art46, art46_1
  , art47, art47_1, art47_2, art48, art49, art50, art51, art52, art53, art54
  , art55, art56, art57, art58, art59, art60, art61, art62, art63, art64
  , art65, art66, art67, art68, art69, art70, art71, art72, art73, art74
  , art75, art76, art77, art78
  ]

/-! ## Verified Theorems (Zero Axioms or Placeholders) -/

theorem count_exact : articles.length = 44 := by decide

theorem unique_ids : hasUniqueIds articles = true := by decide

theorem all_44_active : (activeArticles articles).length = 44 := by decide

theorem zero_derogated : (derogatedArticles articles).length = 0 := by decide

/-- Art. 42.3 inc. 1 literal non-monotonicity: 25 workers requires 1 (>40y), 50 workers gives 0 under floor(1%). -/
theorem art42_3_para1_non_monotone_cliff :
    rule_art42_3_para1Literal 25 = 1 ∧ rule_art42_3_para1Literal 50 = 0 := by decide

/-- Art. 42.3 internal contradiction: at 100 workers, inc. 1 yields 1 (1%) while inc. 2 requires 4 (4%). -/
theorem art42_3_para1_vs_para2_contradiction_at_100 :
    rule_art42_3_para1Literal 100 = 1 ∧
    rule_art42_3_withPara2Floor 100 = 4 ∧
    rule_art42_3_para1Literal 100 < rule_art42_3_withPara2Floor 100 := by decide

/-- Art. 42 num. 33 sharp headcount cliff: 24 workers -> 0 quota, 25 workers -> 1 disabled worker. -/
theorem art42_disability_cliff_24_vs_25 :
    rule_art42_disabilityQuota 24 5 = 0 ∧ rule_art42_disabilityQuota 25 5 = 1 := by decide

/-- Legacy $4 SMVG fine (Art. 42 num. 32) and frozen nominal USD fines (Art. 42 num. 6 & Art. 42.4). -/
theorem archaic_and_nominal_fines_audit :
    rule_art42_iessPlanillaFine_smvg = 400 ∧
    rule_art42_commissaryDailyFineInRange 400 = true ∧
    rule_art42_4_dailyFineInRange 1000 = true := by decide

/-- Arts. 49 & 55 CT: Night (+25%) ≤ Supplemental (+50%) ≤ Extraordinary/Weekend (+100%) pay. -/
theorem art49_and_55_surcharge_hierarchy (base : Cents) :
    base ≤ rule_art49_nightHourlyCents base ∧
    rule_art49_nightHourlyCents base ≤ rule_art55_hourlyPayCents base false ∧
    rule_art55_hourlyPayCents base false ≤ rule_art55_hourlyPayCents base true := by
  unfold rule_art49_nightHourlyCents rule_art55_hourlyPayCents
  simp only [Bool.false_eq_true, ↓reduceIte]
  have h1 : applyBps base 2500 ≤ applyBps base 5000 :=
    applyBps_mono_rate base (by decide : 2500 ≤ 5000)
  have h2 : applyBps base 5000 ≤ base := by
    calc applyBps base 5000 ≤ applyBps base 10000 := applyBps_mono_rate base (by decide : 5000 ≤ 10000)
    _ = base := applyBps_full base
  refine ⟨Nat.le_add_right _ _, Nat.add_le_add_left h1 base, ?_⟩
  calc base + applyBps base 5000 ≤ base + base := Nat.add_le_add_left h2 base
  _ = 2 * base := (Nat.two_mul base).symm

/-- Art. 69 CT: Adult statutory vacation days are bounded above by 30 days (15 base + max 15 seniority). -/
theorem art69_adult_vacation_cap (service : Nat) :
    rule_art69_vacationDays 30 service ≤ 30 := by
  unfold rule_art69_vacationDays
  simp only [show ¬(30 < 16) by decide, show ¬(30 < 18) by decide, ↓reduceIte]
  split
  · exact Nat.add_le_add_left (Nat.min_le_right _ 15) 15
  · decide

/-- Art. 74 vs Art. 76 CT: Employer-denied vacation separated before enjoyment pays strictly double ordinary compensation. -/
theorem art74_double_vs_art76_ordinary {v : Cents} (hv : 0 < v) :
    rule_art76_ordinaryUnenjoyedPay v < rule_art74_employerPostponedUnenjoyedPay v := by
  unfold rule_art76_ordinaryUnenjoyedPay rule_art74_employerPostponedUnenjoyedPay
  rw [Nat.two_mul]
  exact Nat.lt_add_of_pos_left hv

end EcuadorLaborLaw.Corpus.TituloI_Cap4_5
