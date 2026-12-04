# language: es
@EP02 @RNF03 @HU-NF03 @no-funcional
Característica: RNF03 Usabilidad del Modo Anfitrión Simple
  Epic EP02 · Publicación y gestión de cocheras (Equivalente Cap. III: RNF03)
  Como dueño de cochera adulto mayor, quiero que el flujo de publicación y aceptación de reservas tenga como máximo tres pasos, para gestionar mi cochera sin dificultades tecnológicas.

  # Criterio de origen: RNF03-AC01
  Escenario: AC01 · Flujo de publicación de disponibilidad en máximo 3 pasos (positivo)
    Dado que el propietario adulto mayor ingresa al "Modo Anfitrión Simple"
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | paso_1 | Seleccionar día |
      | paso_2 | Marcar bloques libres |
      | paso_3 | Presionar "Confirmar" |
    Cuando el propietario completa la publicación de su horario
    Entonces el flujo completo requiere como máximo 3 pasos sin formularios técnicos adicionales

  # Criterio de origen: RNF03-AC02
  Escenario: AC02 · Flujo de aceptación de solicitud en máximo 3 pasos (positivo)
    Dado que el propietario recibe una notificación de solicitud de reserva
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | paso_1 | Abrir notificación |
      | paso_2 | Revisar perfil verificado (DNI y placa) |
      | paso_3 | Presionar "Aceptar" |
    Cuando el propietario acepta la solicitud
    Entonces la reserva queda confirmada en un máximo de 3 pasos con tipografía legible y botones de alto contraste
