# language: es
@EP01 @RNF05 @HU-NF05 @no-funcional
Característica: RNF05 Protección de datos personales
  Epic EP01 · Identidad, cuentas y protección de datos
  Como usuario de ParkShare, quiero que mis datos personales (DNI, foto, dirección y placa) estén protegidos conforme a la normativa vigente, para operar con privacidad y confianza.

  # Criterio de origen: RNF05-AC01
  Escenario: AC01 · Consentimiento explícito de política de privacidad al registrarse (positivo)
    Dado que un usuario nuevo completa el formulario de registro
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | aceptacion_politica | Marcada |
    Cuando el usuario toca "Registrarse"
    Entonces el sistema registra la fecha, hora y versión del consentimiento de tratamiento de datos personales

  # Criterio de origen: RNF05-AC02
  Escenario: AC02 · Ocultamiento de dirección exacta hasta confirmar reserva (positivo)
    Dado que un conductor explora cocheras disponibles en el mapa sin haber reservado
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | estado_reserva | Sin reserva confirmada |
    Cuando el conductor abre el detalle de una cochera
    Entonces el sistema muestra solo la ubicación aproximada por cuadra y oculta la dirección exacta y teléfono del propietario

  # Criterio de origen: RNF05-AC03
  Escenario: AC03 · Restricción de acceso no autorizado a datos de otros usuarios (negativo)
    Dado que un usuario autenticado intenta consultar el DNI o historial de otro usuario mediante la API
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | usuario_solicitante | Conductor A |
      | recurso_objetivo | DNI de Conductor B |
    Cuando el servidor recibe la petición
    Entonces el sistema responde con estado "403 Forbidden" y registra el intento en el log de auditoría
