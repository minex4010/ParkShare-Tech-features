# language: es
@EP04 @HU11 @funcional
Característica: HU11 Respuesta del propietario a las solicitudes
  Epic EP04 · Reserva de cocheras (Core Business)
  Como dueño de cochera, quiero aceptar o rechazar las solicitudes de reserva tras revisar la identidad del conductor, para mantener el control de quién ingresa a mi propiedad.

  # Criterio de origen: HU11-AC01
  Escenario: AC01 · Aceptación de solicitud de reserva por el propietario (positivo)
    Dado que el propietario tiene una solicitud en estado "Pendiente de aprobación"
    Y revisó el nombre, DNI validado en RENIEC y placa del conductor
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | accion | Aceptar |
    Cuando el propietario presiona "Aceptar"
    Entonces la reserva cambia a "Aceptada, pendiente de pago" y el conductor recibe una notificación para completar el pago

  # Criterio de origen: HU11-AC02
  Escenario: AC02 · Rechazo de solicitud de reserva por el propietario (alterno)
    Dado que el propietario tiene una solicitud en estado "Pendiente de aprobación"
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | accion | Rechazar |
      | motivo | Horario no disponible |
    Cuando el propietario presiona "Rechazar"
    Entonces la reserva cambia a "Rechazada", se libera el bloque temporal y se notifica al conductor para buscar otra cochera
