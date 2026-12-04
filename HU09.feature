# language: es
@EP03 @HU09 @funcional
Característica: HU09 Navegación hacia la cochera reservada
  Epic EP03 · Búsqueda y navegación de cocheras (Equivalente Cap. III: HU03)
  Como conductor, quiero recibir la ruta hasta la cochera que reservé, para llegar sin perderme ni dar vueltas.

  # Criterio de origen: HU09-AC01
  Escenario: AC01 · Inicio de navegación guiada hacia la cochera reservada (positivo)
    Dado que el conductor tiene una reserva confirmada y el GPS activado
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | origen | San Miguel, Lima |
      | destino | Cochera reservada en Jesús María |
    Cuando el conductor presiona "Navegar hacia la cochera"
    Entonces se abre el mapa con la ruta más rápida y tiempo estimado de llegada desde su ubicación actual

  # Criterio de origen: HU09-AC02
  Escenario: AC02 · Error al iniciar navegación sin señal GPS (negativo)
    Dado que el conductor tiene una reserva confirmada pero el dispositivo pierde la señal GPS
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | estado_gps | Sin señal |
    Cuando el conductor presiona "Navegar hacia la cochera"
    Entonces el sistema muestra la dirección exacta en texto para copiarla y notifica "Activa el GPS para iniciar la ruta guiada"
