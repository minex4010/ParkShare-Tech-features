# language: es
@EP01 @HU03 @funcional
Característica: HU03 Verificación de identidad del conductor
  Epic EP01 · Identidad, cuentas y protección de datos (Equivalente Cap. III: HU16)
  Como dueño de cochera, quiero ver el nombre, el DNI validado en RENIEC y la placa del conductor antes de aceptar la reserva, para saber a quién le abro la puerta.

  # Criterio de origen: HU03-AC01
  Escenario: AC01 · Visualización de perfil verificado en solicitud de reserva (positivo)
    Dado que llega una solicitud de reserva de un conductor con identidad validada
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | nombre | Marcela Tarazona |
      | dni_reniec | 71234568 (Validado) |
      | placa | ABC-123 |
      | calificacion | 4.9 estrellas |
    Cuando el propietario abre la solicitud de reserva
    Entonces el sistema muestra el nombre completo, DNI validado en RENIEC, foto del conductor y placa vehicular antes de aceptar

  # Criterio de origen: HU03-AC02
  Escenario: AC02 · Bloqueo de reserva para conductor sin verificación completada (negativo)
    Dado que un conductor aún no ha validado su DNI ni registrado su placa vehicular
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | estado_identidad | Pendiente de verificación |
    Cuando el conductor intenta enviar una solicitud de reserva
    Entonces el sistema impide la solicitud y redirige al flujo de validación de DNI y placa

  # Criterio de origen: HU03-AC03
  Escenario: AC03 · Error de validación con DNI inválido en RENIEC (negativo)
    Dado que el conductor está completando su verificación de identidad
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | dni | 00000000 |
      | placa | XYZ-999 |
    Cuando el sistema consulta el DNI en RENIEC
    Entonces el sistema muestra el mensaje "No se pudo validar el DNI ingresado" y mantiene la cuenta como no verificada
