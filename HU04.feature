# language: es
@EP02 @HU04 @funcional
Característica: HU04 Publicación de cochera con fotos y características
  Epic EP02 · Publicación y gestión de cocheras (Equivalente Cap. III: HU07)
  Como dueño de cochera, quiero registrar mi cochera con fotos, dirección y disponibilidad, para que los conductores la encuentren y confíen en ella.

  # Criterio de origen: HU04-AC01
  Escenario: AC01 · Publicación exitosa de una nueva cochera (positivo)
    Dado que el propietario está en el formulario "Nueva Cochera"
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | fotos | 3 fotos JPG de la cochera y portón |
      | direccion | Jr. Capac Yupanqui 1420, Jesús María |
      | caracteristicas | Techada, portón cerrado, altura 2.2 m |
      | disponibilidad | Lunes a viernes 08:30 - 18:00 |
    Cuando el propietario completa los campos obligatorios y presiona "Publicar"
    Entonces el sistema guarda la cochera con estado "Activa" y la muestra disponible en el mapa

  # Criterio de origen: HU04-AC02
  Escenario: AC02 · Publicación rechazada por falta de fotos obligatorias (negativo)
    Dado que el propietario está en el formulario "Nueva Cochera"
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | fotos | 0 fotos |
      | direccion | Jr. Capac Yupanqui 1420, Jesús María |
    Cuando el propietario presiona "Publicar"
    Entonces el sistema muestra el mensaje "Agrega al menos 1 foto real de tu cochera" y no publica el espacio
