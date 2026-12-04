# language: es
@EP04 @HU12 @funcional
Característica: HU12 Cancelación de reserva con reembolso
  Epic EP04 · Reserva de cocheras (Core Business · Equivalente Cap. III: HU06)
  Como conductor, quiero cancelar una reserva dentro del plazo permitido y recibir el reembolso, para cambiar mis planes sin perder dinero injustamente.

  # Criterio de origen: HU12-AC01
  Escenario: AC01 · Cancelación gratuita dentro del plazo permitido (positivo)
    Dado que la reserva está activa y dentro del plazo de cancelación gratuita
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | anticipacion | 3 horas antes del inicio |
      | monto_pagado | S/ 24.00 |
    Cuando el conductor selecciona "Cancelar reserva" y confirma
    Entonces la reserva se cancela, el espacio se libera de inmediato y se procesa el reembolso automático del 100 %

  # Criterio de origen: HU12-AC02
  Escenario: AC02 · Cancelación fuera del plazo gratuito (alterno)
    Dado que la reserva está activa pero falta menos del tiempo mínimo permitido para cancelar sin cargo
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | anticipacion | 15 minutos antes del inicio |
    Cuando el conductor selecciona "Cancelar reserva"
    Entonces el sistema informa la política de penalidad aplicable antes de solicitar la confirmación final
