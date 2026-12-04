# language: es
@EP04 @HU10 @funcional
Característica: HU10 Solicitud de reserva por bloque horario
  Epic EP04 · Reserva de cocheras (Core Business · Equivalente Cap. III: HU04)
  Como conductor, quiero reservar una cochera por bloques de horas, para asegurar un espacio antes de llegar.

  # Criterio de origen: HU10-AC01
  Escenario: AC01 · Solicitud exitosa de reserva por bloque horario (positivo)
    Dado que el conductor seleccionó una cochera disponible
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | fecha | 2026-11-25 |
      | bloque_horario | 08:30 - 12:30 (4 horas) |
    Cuando el conductor elige el bloque horario y presiona "Reservar"
    Entonces el espacio queda bloqueado temporalmente, la reserva pasa a "Pendiente de aprobación" y se prepara el flujo de pago

  # Criterio de origen: HU10-AC02
  Escenario: AC02 · Intento de reservar un bloque horario ya ocupado (negativo)
    Dado que otro conductor acaba de bloquear el mismo horario segundos antes
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | fecha | 2026-11-25 |
      | bloque_horario | 08:30 - 12:30 |
    Cuando el conductor presiona "Reservar"
    Entonces el sistema muestra el mensaje "Este horario ya no está disponible" y actualiza el calendario de bloques

  # Criterio de origen: HU10-AC03
  Escenario: AC03 · Validación de bloque horario con hora de fin anterior a hora de inicio (negativo)
    Dado que el conductor está seleccionando su horario de reserva
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | hora_inicio | 14:00 |
      | hora_fin | 12:00 |
    Cuando el conductor presiona "Reservar"
    Entonces el sistema muestra el mensaje "Selecciona un rango horario válido" y no permite continuar
