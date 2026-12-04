# language: es
@EP03 @HU08 @funcional
Característica: HU08 Detalle de cochera con fotos, tarifa y reseñas
  Epic EP03 · Búsqueda y navegación de cocheras (Equivalente Cap. III: HU14)
  Como conductor, quiero ver las fotos reales, características, tarifa y reseñas de cada cochera, para confiar en el espacio antes de reservar.

  # Criterio de origen: HU08-AC01
  Escenario: AC01 · Visualización completa del perfil de la cochera y sus reseñas (positivo)
    Dado que el conductor selecciona el marcador de una cochera en el mapa
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | cochera | Cochera Don Humberto - Jesús María |
      | fotos | 3 fotos verificadas |
      | puntaje_promedio | 4.8 estrellas |
      | total_resenas | 12 reseñas |
    Cuando el conductor visualiza el perfil y se desplaza a la sección "Reseñas"
    Entonces el sistema muestra la galería de fotos, características físicas, tarifa por hora, puntaje promedio y comentarios de otros conductores

  # Criterio de origen: HU08-AC02
  Escenario: AC02 · Visualización de cochera nueva sin reseñas previas (alterno)
    Dado que el conductor selecciona una cochera recién publicada sin reservas anteriores
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | total_resenas | 0 |
    Cuando el conductor se desplaza a la sección "Reseñas"
    Entonces el sistema muestra la etiqueta "Cochera nueva" y el mensaje "Aún no tiene calificaciones"
