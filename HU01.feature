# language: es
@EP01 @HU01 @funcional
Característica: HU01 Registro de cuenta por rol
  Epic EP01 · Identidad, cuentas y protección de datos
  Como usuario nuevo de ParkShare, quiero registrarme eligiendo mi rol (conductor o propietario de cochera) con mis datos básicos, para acceder a las funciones correspondientes a mi necesidad.

  # Criterio de origen: HU01-AC01
  Escenario: AC01 · Registro exitoso como conductor (positivo)
    Dado que el usuario está en la pantalla "Crear cuenta"
    Y selecciona el rol "Conductor"
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | nombre | Diego Villalobos |
      | correo | diego.villalobos@correo.pe |
      | celular | 987654321 |
      | contraseña | Segura2026! |
    Cuando el usuario toca "Registrarse"
    Entonces el sistema crea la cuenta con rol "Conductor" y redirige a la pantalla de inicio

  # Criterio de origen: HU01-AC02
  Escenario: AC02 · Registro exitoso como propietario de cochera (positivo)
    Dado que el usuario está en la pantalla "Crear cuenta"
    Y selecciona el rol "Propietario"
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | nombre | Humberto Paredes |
      | correo | humberto.paredes@correo.pe |
      | celular | 912345678 |
      | contraseña | Cochera2026! |
    Cuando el usuario toca "Registrarse"
    Entonces el sistema crea la cuenta con rol "Propietario" y habilita el "Modo Anfitrión Simple"

  # Criterio de origen: HU01-AC03
  Escenario: AC03 · Registro rechazado por correo ya existente (negativo)
    Dado que ya existe una cuenta registrada con el correo "diego.villalobos@correo.pe"
    Y el usuario ingresa los siguientes datos de prueba:
      | dato | valor |
      | correo | diego.villalobos@correo.pe |
      | rol | Conductor |
    Cuando el usuario toca "Registrarse"
    Entonces el sistema muestra el mensaje "Este correo ya está registrado" y no crea una cuenta duplicada
