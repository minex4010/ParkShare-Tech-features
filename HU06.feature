# language: es
@EP03 @HU06 @funcional
Característica: HU06 Mapa de cocheras cercanas
  Epic EP03 · Búsqueda y navegación de cocheras (Equivalente Cap. III: HU01)
  Como conductor, quiero ver en el mapa las cocheras cercanas a mi ubicación, para reducir el tiempo de búsqueda de un espacio.

  # Criterio de origen: HU06-AC01
  Escenario: AC01 · Visualización de cocheras disponibles en un radio de 2 km (positivo)
    Dado que el GPS del celular está activado y la app ParkShare está abierta
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | ubicacion | San Isidro, Lima |
      | radio_busqueda | 2 km |
    Cuando el conductor se encuentra en la pantalla principal del mapa
    Entonces el sistema muestra marcadores de todas las cocheras disponibles dentro de un radio de 2 km

  # Criterio de origen: HU06-AC02
  Escenario: AC02 · Zona sin cocheras disponibles (alterno)
    Dado que el GPS está activado en una zona sin cocheras registradas o libres
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | radio_busqueda | 2 km |
      | cocheras_disponibles | 0 |
    Cuando el conductor visualiza el mapa principal
    Entonces el sistema muestra el mensaje "No hay cocheras disponibles en esta zona" y sugiere ampliar el radio de búsqueda

  # Criterio de origen: HU06-AC03
  Escenario: AC03 · GPS desactivado al abrir el mapa (negativo)
    Dado que el GPS del celular está desactivado
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | permiso_gps | Desactivado |
    Cuando el conductor abre la pantalla principal del mapa
    Entonces el sistema solicita activar la ubicación y ofrece buscar manualmente ingresando un distrito o dirección
