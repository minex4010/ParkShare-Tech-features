# language: es
@EP06 @RNF02 @HU-NF02 @no-funcional
Característica: RNF02 Seguridad de pagos y cifrado de datos
  Epic EP06 · Precios y pagos (Equivalente Cap. III: RNF02)
  Como usuario de ParkShare, quiero que mis datos personales estén cifrados en tránsito y en reposo y que los pagos se procesen mediante una pasarela certificada, para operar con seguridad.

  # Criterio de origen: RNF02-AC01
  Escenario: AC01 · Cifrado de comunicaciones en tránsito mediante TLS (positivo)
    Dado que el usuario inicia sesión o realiza un pago desde la app móvil
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | protocolo | HTTPS / TLS 1.2+ |
    Cuando la app intercambia datos con el servidor de ParkShare
    Entonces toda la comunicación viaja cifrada en tránsito y rechaza conexiones HTTP sin cifrar

  # Criterio de origen: RNF02-AC02
  Escenario: AC02 · Procesamiento de tarjetas mediante pasarela certificada PCI-DSS (positivo)
    Dado que el conductor ingresa los datos de su tarjeta para pagar una reserva
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | almacenamiento_cvv | Prohibido en base de datos local |
      | tokenizacion | Pasarela certificada PCI-DSS |
    Cuando se envía la transacción de pago
    Entonces la pasarela certificada tokeniza y procesa el cobro sin que ParkShare almacene el número completo ni el CVV de la tarjeta

  # Criterio de origen: RNF02-AC03
  Escenario: AC03 · Cifrado de datos sensibles en reposo (positivo)
    Dado que el sistema guarda datos personales del usuario (DNI, correo, credenciales)
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | contraseñas | Hash seguro con sal |
      | datos_sensibles | Cifrado AES-256 en reposo |
    Cuando se inspeccionan los registros en la base de datos
    Entonces ningún dato sensible ni contraseña se almacena en texto plano
