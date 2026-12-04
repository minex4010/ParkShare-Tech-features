# language: es
@EP07 @HU21 @funcional
Característica: HU21 Calificación mutua tras la reserva
  Epic EP07 · Confianza, reputación y soporte (Equivalente Cap. III: HU13)
  Como conductor y propietario, quiero calificar la experiencia de 1 a 5 estrellas al terminar la reserva, para construir reputación y ayudar a otros usuarios a elegir con confianza.

  # Criterio de origen: HU21-AC01
  Escenario: AC01 · Calificación obligatoria de la cochera tras finalizar la reserva (positivo)
    Dado que la reserva del conductor concluyó con éxito
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | puntaje | 5 estrellas |
      | comentario | Cochera techada y muy segura cerca del Estadio Nacional |
    Cuando el conductor abre la aplicación nuevamente y envía su calificación
    Entonces el sistema guarda la reseña y actualiza el puntaje promedio de la cochera

  # Criterio de origen: HU21-AC02
  Escenario: AC02 · Calificación del conductor por parte del propietario (positivo)
    Dado que el conductor retiró su vehículo y la reserva pasó a estado "Completada"
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | puntaje | 5 estrellas |
      | comentario | Puntual y cuidadoso con el portón |
    Cuando el propietario califica al conductor y presiona "Enviar"
    Entonces el sistema registra la calificación y actualiza el puntaje promedio visible en el perfil del conductor
