# language: es
@EP01 @HU02 @funcional
Característica: HU02 Inicio de sesión y recuperación de acceso
  Epic EP01 · Identidad, cuentas y protección de datos
  Como usuario registrado de ParkShare, quiero iniciar sesión con mis credenciales y poder recuperar mi contraseña si la olvido, para acceder de forma segura a mi cuenta.

  # Criterio de origen: HU02-AC01
  Escenario: AC01 · Inicio de sesión exitoso (positivo)
    Dado que el usuario tiene una cuenta activa en ParkShare
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | correo | marcela.tarazona@correo.pe |
      | contraseña | Oficina2026! |
    Cuando el usuario toca "Iniciar sesión"
    Entonces el sistema autentica al usuario y muestra la pantalla principal correspondiente a su rol

  # Criterio de origen: HU02-AC02
  Escenario: AC02 · Inicio de sesión con contraseña incorrecta (negativo)
    Dado que el usuario está en la pantalla "Iniciar sesión"
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | correo | marcela.tarazona@correo.pe |
      | contraseña | ClaveErronea123 |
    Cuando el usuario toca "Iniciar sesión"
    Entonces el sistema muestra el mensaje "Correo o contraseña incorrectos" y mantiene el acceso bloqueado

  # Criterio de origen: HU02-AC03
  Escenario: AC03 · Solicitud de recuperación de acceso (alterno)
    Dado que el usuario olvidó su contraseña y toca "¿Olvidaste tu contraseña?"
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | correo | marcela.tarazona@correo.pe |
    Cuando el usuario toca "Enviar enlace de recuperación"
    Entonces el sistema envía un correo con un enlace temporal de restablecimiento válido por 15 minutos
