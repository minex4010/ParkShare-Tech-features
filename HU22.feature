# language: es
@EP07 @HU22 @funcional
Característica: HU22 Reporte de daños o incidentes
  Epic EP07 · Confianza, reputación y soporte
  Como conductor o propietario, quiero reportar daños materiales o incidentes ocurridos durante la reserva con evidencia fotográfica, para recibir atención de soporte y seguimiento formal.

  # Criterio de origen: HU22-AC01
  Escenario: AC01 · Registro de reporte de incidente con evidencia fotográfica (positivo)
    Dado que ocurrió un daño o incidente durante una reserva activa o recién finalizada
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | tipo_incidente | Daño en portón / vehículo |
      | fotos_evidencia | 2 fotos JPG |
      | descripcion | Raspadura leve al maniobrar en la salida |
    Cuando el usuario completa el formulario en "Reportar incidente" y presiona "Enviar"
    Entonces el sistema crea un ticket de soporte con número de seguimiento y notifica a las partes involucradas

  # Criterio de origen: HU22-AC02
  Escenario: AC02 · Validación de evidencia mínima en el reporte de daños (negativo)
    Dado que el usuario intenta registrar un reporte de daño material sin adjuntar descripción ni fotos
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | fotos_evidencia | 0 fotos |
      | descripcion | (vacío) |
    Cuando el usuario presiona "Enviar"
    Entonces el sistema muestra el mensaje "Describe el incidente y adjunta al menos una foto de evidencia" y no registra el ticket
