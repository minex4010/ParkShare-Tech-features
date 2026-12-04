# language: es
@EP02 @HU05 @funcional
Característica: HU05 Disponibilidad en dos toques
  Epic EP02 · Publicación y gestión de cocheras (Equivalente Cap. III: HU15)
  Como dueño de cochera, quiero marcar en dos toques los bloques en que mi cochera está libre, para generar ingreso sin formularios complicados.

  # Criterio de origen: HU05-AC01
  Escenario: AC01 · Publicación rápida de bloques horarios libres (positivo)
    Dado que el propietario está en "Modo Anfitrión Simple" con su cochera registrada
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | bloque_1 | Lunes 08:30 - 13:00 |
      | bloque_2 | Lunes 13:00 - 18:00 |
    Cuando el propietario marca ambos bloques horarios como libres y confirma
    Entonces los bloques quedan publicados y visibles para conductores en menos de 5 segundos

  # Criterio de origen: HU05-AC02
  Escenario: AC02 · Desactivación de bloque horario sin reservas activas (alterno)
    Dado que el propietario tiene un bloque horario publicado sin reservas confirmadas
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | bloque | Martes 14:00 - 18:00 |
      | reservas_activas | 0 |
    Cuando el propietario desmarca el bloque horario y confirma
    Entonces el bloque deja de mostrarse disponible para nuevas reservas de inmediato
