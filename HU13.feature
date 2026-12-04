# language: es
@EP04 @HU13 @funcional
Característica: HU13 Reserva recurrente en días fijos
  Epic EP04 · Reserva de cocheras (Core Business)
  Como conductor de ruta por oficio, quiero programar reservas recurrentes en días fijos de la semana, para asegurar mi cochera laboral sin repetir el proceso cada día.

  # Criterio de origen: HU13-AC01
  Escenario: AC01 · Creación exitosa de reserva recurrente semanal (positivo)
    Dado que el conductor visualiza una cochera disponible en San Isidro
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | dias | Lunes, Miércoles, Viernes |
      | horario | 08:00 - 17:00 |
      | duracion | 4 semanas |
    Cuando el conductor selecciona "Reserva recurrente" y confirma
    Entonces el sistema genera la serie de reservas para los días seleccionados y muestra el resumen consolidado

  # Criterio de origen: HU13-AC02
  Escenario: AC02 · Conflicto parcial en una fecha de la serie recurrente (alterno)
    Dado que el conductor solicita una reserva recurrente de lunes a viernes
    Y uno de los días solicitados ya tiene una reserva previa
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | fecha_en_conflicto | Jueves 03/12/2026 |
    Cuando el sistema valida la disponibilidad de la serie
    Entonces el sistema indica qué fecha no está disponible y permite confirmar los días restantes o elegir otra cochera
