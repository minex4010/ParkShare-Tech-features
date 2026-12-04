# language: es
@EP03 @HU07 @funcional
Característica: HU07 Filtrado de cocheras
  Epic EP03 · Búsqueda y navegación de cocheras (Equivalente Cap. III: HU02)
  Como conductor, quiero filtrar cocheras por precio máximo, distancia y horario disponible, para elegir la opción que mejor se ajuste a mi necesidad.

  # Criterio de origen: HU07-AC01
  Escenario: AC01 · Filtrado por precio máximo por hora (positivo)
    Dado que el conductor ve el mapa de cocheras disponibles
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | precio_maximo | S/ 10.00 |
    Cuando el conductor ingresa "S/ 10" como precio máximo y selecciona "Aplicar"
    Entonces el mapa muestra únicamente cocheras con precio por hora igual o menor a S/ 10.00

  # Criterio de origen: HU07-AC02
  Escenario: AC02 · Filtrado combinado por distancia y horario disponible (positivo)
    Dado que el conductor ve el mapa de cocheras en Jesús María
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | distancia_maxima | 4 cuadras |
      | horario | 18:00 - 23:00 |
    Cuando el conductor aplica ambos filtros
    Entonces el sistema muestra solo las cocheras libres en ese horario dentro de 4 cuadras del destino

  # Criterio de origen: HU07-AC03
  Escenario: AC03 · Filtros sin coincidencias (alterno)
    Dado que el conductor configura filtros muy restrictivos
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | precio_maximo | S/ 1.00 |
      | distancia_maxima | 1 cuadra |
    Cuando el conductor selecciona "Aplicar"
    Entonces el sistema muestra "Sin resultados para los filtros aplicados" y ofrece el botón "Limpiar filtros"
