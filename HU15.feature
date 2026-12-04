# language: es
@EP05 @HU15 @funcional
Característica: HU15 Alerta de fin de reserva y extensión
  Epic EP05 · Control de acceso y uso del espacio
  Como conductor, quiero recibir una alerta antes de que termine mi horario reservado y poder extenderlo desde la app, para evitar retrasos o cargos imprevistos.

  # Criterio de origen: HU15-AC01
  Escenario: AC01 · Alerta preventiva 15 minutos antes del fin de la reserva y extensión exitosa (positivo)
    Dado que el conductor tiene una reserva "En curso" y faltan 15 minutos para la hora de fin
    Y el siguiente bloque horario de la cochera está libre
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | tiempo_restante | 15 minutos |
      | extension_solicitada | 1 hora adicional |
    Cuando el conductor recibe la notificación y presiona "Extender 1 hora"
    Entonces el sistema amplía el horario de fin, calcula el monto adicional y confirma la extensión

  # Criterio de origen: HU15-AC02
  Escenario: AC02 · Extensión no disponible por reserva siguiente confirmada (alterno)
    Dado que faltan 15 minutos para finalizar la reserva
    Y otro conductor ya tiene reservado el bloque inmediato siguiente
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | siguiente_bloque | Ocupado |
    Cuando el conductor presiona "Extender"
    Entonces el sistema informa "No es posible extender porque hay una reserva siguiente" y recuerda retirar el vehículo a tiempo
