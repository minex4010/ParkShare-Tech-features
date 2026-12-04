# language: es
@EP07 @HU20 @funcional
Característica: HU20 Reporte de cochera ocupada
  Epic EP07 · Confianza, reputación y soporte (Equivalente Cap. III: HU12)
  Como conductor, quiero reportar una cochera que aparece libre pero está ocupada, para que el sistema corrija la información sin cobrarme.

  # Criterio de origen: HU20-AC01
  Escenario: AC01 · Reporte de cochera físicamente ocupada al llegar (positivo)
    Dado que el conductor llega a la cochera reservada y encuentra el espacio físicamente ocupado
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | motivo | Cochera Ocupada |
      | evidencia | Foto de la cochera ocupada |
    Cuando el conductor presiona "Reportar problema" y elige "Cochera Ocupada"
    Entonces la reserva se cancela sin penalidad, se procesa el reembolso y la cochera se oculta temporalmente del mapa

  # Criterio de origen: HU20-AC02
  Escenario: AC02 · Notificación al propietario por reporte de espacio ocupado (positivo)
    Dado que un conductor reportó una cochera como ocupada
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | estado_cochera | Oculta temporalmente |
    Cuando el sistema registra el reporte
    Entonces envía una alerta al propietario para que actualice su disponibilidad antes de volver a publicarla

  # Criterio de origen: HU20-AC03
  Escenario: AC03 · Sugerencia de cocheras alternativas cercanas tras el reporte (alterno)
    Dado que la reserva fue cancelada por reporte de cochera ocupada
    Y existen otras cocheras libres en un radio de 2 km
    Cuando el sistema confirma la cancelación sin cobro
    Entonces muestra en pantalla opciones de cocheras disponibles cercanas para reubicar al conductor rápidamente
