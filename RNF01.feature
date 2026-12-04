# language: es
@EP03 @RNF01 @HU-NF01 @no-funcional
Característica: RNF01 Rendimiento del mapa interactivo
  Epic EP03 · Búsqueda y navegación de cocheras (Equivalente Cap. III: RNF01)
  Como conductor, quiero que el mapa con cocheras cercanas cargue en menos de 2 segundos en el 95 % de las consultas, para encontrar disponibilidad sin demoras.

  # Criterio de origen: RNF01-AC01
  Escenario: AC01 · Tiempo de carga del mapa bajo condiciones normales (positivo)
    Dado que el conductor abre el mapa en una zona piloto con red 4G/LTE
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | consultas_simuladas | 100 consultas concurrentes |
      | umbral_p95 | < 2.0 segundos |
    Cuando el sistema procesa las consultas de cocheras en un radio de 2 km
    Entonces el percentil 95 del tiempo de carga del mapa y marcadores es menor a 2 segundos

  # Criterio de origen: RNF01-AC02
  Escenario: AC02 · Actualización fluida al desplazar el mapa (positivo)
    Dado que el conductor arrastra el mapa desde Lince hacia San Isidro
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | tiempo_maximo_respuesta | 2.0 segundos |
    Cuando el mapa solicita los marcadores de la nueva área visible
    Entonces los nuevos marcadores se renderizan en menos de 2 segundos sin bloquear la interfaz
