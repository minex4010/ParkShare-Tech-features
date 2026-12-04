# language: es
@EP05 @HU14 @funcional
Característica: HU14 Validación de ingreso y salida con QR y geolocalización
  Epic EP05 · Control de acceso y uso del espacio
  Como conductor y propietario, quiero confirmar el ingreso y la salida del vehículo mediante código QR y geolocalización del celular, para registrar el tiempo real de uso sin necesidad de sensores físicos en el MVP.

  # Criterio de origen: HU14-AC01
  Escenario: AC01 · Registro exitoso de ingreso mediante código QR (positivo)
    Dado que el conductor tiene una reserva "Pagada" y se encuentra en la puerta de la cochera (radio GPS válido)
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | estado_reserva | Pagada |
      | codigo_qr | QR-PS-2026-0014 |
      | distancia_gps | 10 metros |
    Cuando el propietario escanea el código QR del conductor
    Entonces el sistema registra la hora exacta de ingreso, cambia el estado a "En curso" e inicia el temporizador

  # Criterio de origen: HU14-AC02
  Escenario: AC02 · Registro exitoso de salida mediante código QR (positivo)
    Dado que la reserva está en estado "En curso" y el vehículo se retira dentro del horario pactado
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | estado_reserva | En curso |
      | hora_salida | Dentro del bloque reservado |
    Cuando se valida el código QR de salida
    Entonces el sistema registra la hora de salida, marca la reserva como "Completada" y libera la cochera

  # Criterio de origen: HU14-AC03
  Escenario: AC03 · Rechazo de código QR inválido o vencido (negativo)
    Dado que se intenta escanear un código QR que no corresponde a una reserva activa en esa cochera
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | codigo_qr | QR-INVALIDO-999 |
    Cuando el propietario escanea el código QR
    Entonces el sistema muestra el mensaje "Código QR inválido o vencido" y no registra el ingreso

  # Criterio de origen: HU14-AC04
  Escenario: AC04 · Validación rechazada por ubicación fuera del rango de la cochera (negativo)
    Dado que el conductor intenta confirmar ingreso o salida estando lejos de la dirección de la cochera
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | distancia_gps | 650 metros |
    Cuando se intenta validar el acceso
    Entonces el sistema muestra el mensaje "Debes encontrarte en la cochera para registrar el acceso" y bloquea la confirmación
